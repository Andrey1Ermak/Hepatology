import XCTest
@testable import HepReference

/// F-2026-12-12-1…3 "nothing is lost" (F-2026-12-04-1): the First contact,
/// Don't miss and Pearls & pitfalls sections of an algorithm card were
/// folded into its decision key. For every folded card, each order and
/// group label of the old `workup` is in the key's `orders` word for word,
/// and each fact of each old Don't-miss and pearl line is somewhere in the
/// key. Part of the release gate — never weaken it (§8).
final class FoldedSectionsTests: XCTestCase {
    private let bundle = Bundle(for: FoldedSectionsTests.self)

    private struct Folded: Decodable {
        struct Line: Decodable {
            let text: String
            let fragments: [String]
            /// pearl / pitfall for the old Pearls lines.
            let k: String?
        }
        let card: String
        let workup: [WorkupGroup]
        let dontMiss: [Line]
        let pearls: [Line]

        enum CodingKeys: String, CodingKey {
            case card, workup, pearls
            case dontMiss = "dont_miss"
        }
    }

    private func fixture() throws -> [Folded] {
        try JSONDecoder().decode([Folded].self, from: Data(FoldedSectionsFixture.json.utf8))
    }

    private func card(_ id: String) throws -> Card {
        let url = try XCTUnwrap(bundle.url(forResource: id, withExtension: "json", subdirectory: "Content/Cards"), id)
        return try JSONDecoder().decode(Card.self, from: Data(contentsOf: url))
    }

    private func keys(of card: Card) throws -> [DecisionKey] {
        XCTAssertFalse(card.keyIds.isEmpty, "\(card.id): a card whose key carries its sections needs its key")
        return try card.keyIds.map { try XCTUnwrap(DecisionKey.load(keyId: $0, bundle: bundle), $0) }
    }

    /// Every line of text a reader can meet in the key.
    private func corpus(_ keys: [DecisionKey]) -> String {
        keys.flatMap { key in
            key.steps.flatMap { step -> [String] in
                var lines = [step.h, step.q] + (step.hint.map { [$0] } ?? []) + step.notes.map(\.text)
                lines += step.orders.flatMap { [$0.label] + $0.items }
                for option in step.options {
                    lines.append(option.label)
                    if let out = option.out {
                        lines += [out.text] + out.notes.map(\.text) + out.orders.flatMap { [$0.label] + $0.items }
                    }
                }
                return lines
            }
        }
        .joined(separator: "\n")
    }

    func testFixtureCoversDistinctCards() throws {
        let ids = try fixture().map(\.card)
        XCTAssertFalse(ids.isEmpty)
        XCTAssertEqual(Set(ids).count, ids.count)
    }

    /// The sections are gone from the card — the key is the only copy.
    func testFoldedCardsNoLongerCarryTheSections() throws {
        for folded in try fixture() {
            let card = try card(folded.card)
            for block in card.blocks {
                switch block {
                case .workup: XCTFail("\(card.id): First contact block still present")
                case .pearls: XCTFail("\(card.id): Pearls block still present")
                case .list where CardAnatomy.section(named: block.displayHeading?.replacingOccurrences(of: "\u{2019}", with: "'")) == "Don't miss":
                    XCTFail("\(card.id): Don't miss block still present")
                default: break
                }
            }
        }
    }

    /// A card born in the final anatomy (D-2026-12-21-1) is not also in the
    /// frozen fixture, and its key carries all three folded sections.
    func testBornInKeyCardsCarryTheSectionsInTheirKey() throws {
        let frozen = Set(try fixture().map(\.card))
        XCTAssertTrue(FoldedSectionsFixture.bornInKey.isDisjoint(with: frozen))
        for id in FoldedSectionsFixture.bornInKey {
            let card = try card(id)
            let keys = try keys(of: card)
            XCTAssertFalse(keys.flatMap(\.allOrders).isEmpty, "\(id): key has no orders")
            let notes = keys.flatMap(\.allNotes)
            XCTAssertTrue(notes.contains { $0.k == .dontmiss }, "\(id): key has no dontmiss note")
            XCTAssertTrue(notes.contains { $0.k == .pearl || $0.k == .pitfall }, "\(id): key has no pearl or pitfall")
            for block in card.blocks {
                if case .workup = block { XCTFail("\(id): born in the key, yet has a First contact block") }
                if case .pearls = block { XCTFail("\(id): born in the key, yet has a Pearls block") }
                if case .list = block, CardAnatomy.section(named: block.displayHeading?.replacingOccurrences(of: "\u{2019}", with: "'")) == "Don't miss" {
                    XCTFail("\(id): born in the key, yet has a Don't miss block")
                }
                if case .ageSwitch = block { XCTFail("\(id): born in the key, yet has an age switch") }
            }
            XCTAssertTrue(card.pathIds.isEmpty, "\(id): born in the key, yet has a pathway")
        }
    }

    func testEveryOrderAndGroupLabelIsInTheKey() throws {
        for folded in try fixture() {
            let orders = try keys(of: card(folded.card)).flatMap(\.allOrders)
            let labels = Set(orders.map(\.label))
            let items = Set(orders.flatMap(\.items))
            for group in folded.workup {
                XCTAssertTrue(labels.contains(group.label), "\(folded.card): group '\(group.label)' lost")
                for item in group.items {
                    XCTAssertTrue(items.contains(item), "\(folded.card): order '\(item)' (\(group.label)) lost")
                }
            }
        }
    }

    func testEveryDontMissAndPearlFactIsInTheKey() throws {
        for folded in try fixture() {
            let text = corpus(try keys(of: card(folded.card)))
            for line in folded.dontMiss + folded.pearls {
                XCTAssertFalse(line.fragments.isEmpty, "\(folded.card): '\(line.text)' has no fragments")
                for fragment in line.fragments {
                    XCTAssertTrue(text.contains(fragment), "\(folded.card): '\(fragment)' from '\(line.text)' lost")
                }
            }
        }
    }

    /// The folded card uses the new note kinds, and pitfalls stay
    /// pitfalls: the first fact of every old pitfall is in a `pitfall` note
    /// (a pearl may become a pitfall where it changes the decision, never
    /// the reverse).
    func testFoldedCardsUseTheNoteKinds() throws {
        for folded in try fixture() {
            let notes = try keys(of: card(folded.card)).flatMap(\.allNotes)
            XCTAssertTrue(notes.contains { $0.k == .dontmiss }, "\(folded.card): no dontmiss note")
            let pitfalls = notes.filter { $0.k == .pitfall }.map(\.text)
            for line in folded.pearls where line.k == "pitfall" {
                let first = try XCTUnwrap(line.fragments.first)
                XCTAssertTrue(pitfalls.contains { $0.contains(first) }, "\(folded.card): pitfall '\(first)' is no longer a pitfall")
            }
        }
    }

    /// A section lives in one place: a folded card has no block for it, and
    /// no other algorithm card shows the same content twice (a First
    /// contact block and orders in its key, a Don't miss list and dontmiss
    /// notes, a Pearls block and pearl / pitfall notes).
    func testNoCardHasASectionBothAsBlockAndInTheKey() throws {
        guard let dir = bundle.url(forResource: "Cards", withExtension: nil, subdirectory: "Content") else {
            return XCTFail("Content/Cards missing")
        }
        for url in try FileManager.default.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil) where url.pathExtension == "json" {
            let card = try JSONDecoder().decode(Card.self, from: Data(contentsOf: url))
            guard card.cat != .ref else { continue }
            let keys = card.keyIds.compactMap { DecisionKey.load(keyId: $0, bundle: bundle) }
            let notes = keys.flatMap(\.allNotes)
            let hasWorkup = card.blocks.contains { if case .workup = $0 { true } else { false } }
            let hasPearls = card.blocks.contains { if case .pearls = $0 { true } else { false } }
            let hasDontMiss = card.blocks.contains {
                if case .list = $0 { CardAnatomy.section(named: $0.displayHeading?.replacingOccurrences(of: "\u{2019}", with: "'")) == "Don't miss" } else { false }
            }
            if hasWorkup { XCTAssertTrue(keys.allSatisfy { $0.allOrders.isEmpty }, "\(card.id): First contact both as block and in the key") }
            if hasDontMiss { XCTAssertFalse(notes.contains { $0.k == .dontmiss }, "\(card.id): Don't miss both as block and in the key") }
            if hasPearls { XCTAssertFalse(notes.contains { $0.k == .pearl || $0.k == .pitfall }, "\(card.id): Pearls both as block and in the key") }
        }
    }

    func testOrdersAlongAPathMergeByLabelAndDropRepeats() throws {
        let json = #"""
        {"id":"x","start":"a","steps":[
         {"id":"a","h":"A","q":"Q","orders":[{"label":"Blood","items":["INR","ALT"]}],
          "options":[{"label":"go","next":"b","out":{"text":"Do","orders":[{"label":"Imaging","items":["Ultrasound"]}]}},{"label":"stop","out":{"text":"End"}}]},
         {"id":"b","h":"B","q":"Q","orders":[{"label":"Blood","items":["ALT","CK"]}],
          "options":[{"label":"x","out":{"text":"X","orders":[{"label":"If anemia","items":["ALT"]}]}},{"label":"y","out":{"text":"Y"}}]}]}
        """#
        let key = try JSONDecoder().decode(DecisionKey.self, from: Data(json.utf8))
        let a = try XCTUnwrap(key.step("a")), b = try XCTUnwrap(key.step("b"))
        let merged = DecisionKey.ordersAlong([(a, a.options[0]), (b, b.options[0])])
        // Repeats drop within a label; under another label (its condition) they stay.
        XCTAssertEqual(merged.map(\.label), ["Blood", "Imaging", "If anemia"])
        XCTAssertEqual(merged.map(\.items), [["INR", "ALT", "CK"], ["Ultrasound"], ["ALT"]])
        XCTAssertEqual(key.faults, [])
    }

    func testEmptyOrderGroupIsAFault() throws {
        let json = #"""
        {"id":"x","start":"a","steps":[
         {"id":"a","h":"A","q":"Q","orders":[{"label":"Blood","items":[]}],
          "options":[{"label":"x","out":{"text":"X"}},{"label":"y","out":{"text":"Y"}}]}]}
        """#
        let key = try JSONDecoder().decode(DecisionKey.self, from: Data(json.utf8))
        XCTAssertEqual(key.faults, ["x/a: order group 'Blood' without a label or items"])
    }
}
