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

    /// Since the v0.2 audit (D-2026-12-25-1) nothing of the old rollback
    /// may sit beside a key: the gate flags a "Red flags" note, an age switch
    /// and a pathway on a keyed card, but not another crit warning; a card
    /// without a key still has to open on its red flags.
    func testGateRejectsTheOldRollbackBesideAKey() throws {
        func violations(_ blocks: String) throws -> [String] {
            let json = #"{"id":"x","title":"X","code":"","cat":"labs","acu":"rt","tags":[],"entry":"lab","blocks":["# + blocks + "]}"
            return ContentGate.anatomyViolations(of: try JSONDecoder().decode(Card.self, from: Data(json.utf8)))
        }
        let key = #"{"t":"key","h":"Algorithm","key_id":"x"}"#
        let redFlags = #"{"t":"note","k":"crit","h":"Red flags","text":"a"}"#
        let warning = #"{"t":"note","k":"crit","h":"Before any biopsy","text":"b"}"#
        let ageSwitch = #"{"t":"age_switch","h":"Age","options":[{"age":"neo","label":"0","path_id":"p1"},{"age":"teen","label":"1","path_id":"p2"}]}"#
        let pathway = #"{"t":"pathway","h":"Algorithm","path_id":"p3"}"#
        let beside = "x: a \"Red flags\" note beside the key — the key's sick step carries them"
        let pathBeside = "x: pathway or age_switch beside the key — the key is the algorithm"
        XCTAssertTrue(try violations(key + "," + redFlags).contains(beside))
        XCTAssertTrue(try violations(key + "," + ageSwitch).contains(pathBeside))
        XCTAssertTrue(try violations(pathway + "," + key).contains(pathBeside))
        let clean = try violations(key + "," + warning)
        XCTAssertFalse(clean.contains(beside) || clean.contains(pathBeside), "\(clean)")
        XCTAssertFalse(clean.contains { $0.contains("first block must be red flags") }, "\(clean)")
        XCTAssertTrue(try violations(pathway).contains { $0.contains("first block must be red flags") })
    }

    /// Every block a keyed card holds is drawn (bar the hidden sections):
    /// the key no longer hides anything beside it.
    func testKeyHidesNothingBesideIt() throws {
        let json = #"""
        {"id":"x","title":"X","code":"","cat":"labs","acu":"rt","tags":[],"blocks":[
          {"t":"key","h":"Algorithm","key_id":"x"},
          {"t":"note","k":"crit","h":"Before any biopsy","text":"b"}]}
        """#
        let card = try JSONDecoder().decode(Card.self, from: Data(json.utf8))
        XCTAssertEqual(card.shownBlocks.count, 2)
    }
}
