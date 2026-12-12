import XCTest
@testable import HepReference

/// The dichotomous-key model (F-2026-12-04-7): decoding, links, and the
/// structural checks the integrity gate relies on.
final class DecisionKeyTests: XCTestCase {
    private func key(_ json: String) throws -> DecisionKey {
        try JSONDecoder().decode(DecisionKey.self, from: Data(json.utf8))
    }

    private let sound = #"""
    {"id":"k","start":"a","steps":[
      {"id":"a","h":"Age","q":"How old?","options":[
        {"label":"Newborn","age":"neo","next":"b"},
        {"label":"Older","out":{"kind":"dc","text":"Clinic","link_card_id":"alt_elevated"}}]},
      {"id":"b","h":"Sick?","notes":[{"text":"Check","k":"warn","link_calc_id":"c_uln","link_label":"ULN"}],
       "q":"Any?","hint":"First that fits","options":[
        {"label":"Yes","out":{"kind":"picu","text":"Call now","notes":[{"text":"Dose","link_calc_id":"nac"}]}},
        {"label":"INR high","out":{"text":"Vitamin K","link_card_id":"inr_prolonged"},"next":"c"},
        {"label":"No","out":{"text":"Repeat"}}]},
      {"id":"c","h":"Recheck","q":"INR?","options":[
        {"label":"High","out":{"kind":"picu","text":"Call"}},
        {"label":"Normal","out":{"text":"Home"}}]}]}
    """#

    func testDecodesStepsOptionsAndOutcomes() throws {
        let k = try key(sound)
        XCTAssertEqual(k.start, "a")
        XCTAssertEqual(k.steps.count, 3)
        let b = try XCTUnwrap(k.step("b"))
        XCTAssertEqual(b.hint, "First that fits")
        XCTAssertEqual(b.notes.first?.k, .warn)
        XCTAssertEqual(b.options[0].out?.kind, .picu)
        XCTAssertNil(b.options[2].out?.kind)
        XCTAssertEqual(k.step("a")?.options[0].age, .neo)
        XCTAssertEqual(b.options[1].next, "c")
        XCTAssertTrue(k.step("c")?.notes.isEmpty ?? false)
    }

    func testCollectsLinksInFileOrder() throws {
        let k = try key(sound)
        XCTAssertEqual(k.cardLinks, ["alt_elevated", "inr_prolonged"])
        XCTAssertEqual(k.calcLinks, ["c_uln", "nac"])
        XCTAssertEqual(k.calcRefs.first?.label, "ULN")
    }

    func testSoundKeyHasNoFaults() throws {
        XCTAssertEqual(try key(sound).faults, [])
    }

    func testFaultsCatchDeadEndsMissingStepsOrphansAndLoops() throws {
        let k = try key(#"""
        {"id":"k","start":"a","steps":[
          {"id":"a","h":"A","q":"?","options":[{"label":"x","next":"b"},{"label":"y"}]},
          {"id":"b","h":"B","q":"?","options":[{"label":"back","next":"a"},{"label":"z","next":"nowhere"}]},
          {"id":"o","h":"O","q":"?","options":[{"label":"only","out":{"text":"t"}}]}]}
        """#)
        let faults = k.faults
        XCTAssertTrue(faults.contains("k/a: answer 'y' is a dead end"), "\(faults)")
        XCTAssertTrue(faults.contains("k/b: next 'nowhere' is not a step"), "\(faults)")
        XCTAssertTrue(faults.contains("k: step 'o' is never reached"), "\(faults)")
        XCTAssertTrue(faults.contains("k/o: fewer than two answers"), "\(faults)")
        XCTAssertTrue(faults.contains { $0.hasPrefix("k: loop through") }, "\(faults)")
    }

    func testFaultsCatchMisplacedOrRepeatedAgeAnswers() throws {
        let k = try key(#"""
        {"id":"k","start":"a","steps":[
          {"id":"a","h":"A","q":"?","options":[{"label":"x","age":"neo","next":"b"},{"label":"y","age":"neo","out":{"text":"t"}}]},
          {"id":"b","h":"B","q":"?","options":[{"label":"z","age":"teen","out":{"text":"t"}},{"label":"w","out":{"text":"t"}}]}]}
        """#)
        XCTAssertTrue(k.faults.contains("k/a: an age is offered twice"), "\(k.faults)")
        XCTAssertTrue(k.faults.contains("k/b: age answers off the start step"), "\(k.faults)")
    }

    /// With keys on, a card that has one hides the red flags, pathway and
    /// age switch it replaces; a card without one is untouched.
    func testKeyReplacesRedFlagsPathwayAndAgeSwitchOnScreen() throws {
        let json = #"""
        {"id":"x","title":"X","code":"","cat":"labs","acu":"rt","tags":[],"blocks":[
          {"t":"note","k":"crit","h":"Red flags","text":"a"},
          {"t":"age_switch","h":"Age","options":[{"age":"neo","label":"0","path_id":"p1"},{"age":"teen","label":"1","path_id":"p2"}]},
          {"t":"key","h":"Algorithm","key_id":"x"},
          {"t":"pathway","h":"Algorithm","path_id":"p3"}]}
        """#
        let card = try JSONDecoder().decode(Card.self, from: Data(json.utf8))
        XCTAssertEqual(card.keyIds, ["x"])
        let shown = card.shownBlocks.map { block -> String in
            switch block {
            case .note: "note"
            case .ageSwitch: "age_switch"
            case .key: "key"
            case .pathway: "pathway"
            default: "other"
            }
        }
        XCTAssertEqual(shown, FeatureFlags.showsDecisionKeys ? ["key"] : ["note", "age_switch", "pathway"])
    }

    /// Only the "Red flags" note goes with the key: a crit warning with
    /// another title stays, and a card without a key keeps its red flags.
    func testKeyHidesOnlyTheRedFlagsNote() throws {
        func shownNotes(_ blocks: String) throws -> [String] {
            let json = #"{"id":"x","title":"X","code":"","cat":"labs","acu":"rt","tags":[],"blocks":["# + blocks + "]}"
            let card = try JSONDecoder().decode(Card.self, from: Data(json.utf8))
            return card.shownBlocks.compactMap { if case .note(let b) = $0 { b.h } else { nil } }
        }
        let notes = #"""
        {"t":"note","k":"crit","h":"Red flags","text":"a"},
        {"t":"note","k":"crit","h":"Before any biopsy","text":"b"},
        {"t":"note","k":"warn","h":"Red flags","text":"c"}
        """#
        XCTAssertEqual(try shownNotes(notes + #",{"t":"key","h":"Algorithm","key_id":"x"}"#),
                       FeatureFlags.showsDecisionKeys ? ["Before any biopsy", "Red flags"] : ["Red flags", "Before any biopsy", "Red flags"])
        XCTAssertEqual(try shownNotes(notes), ["Red flags", "Before any biopsy", "Red flags"])
    }
}
