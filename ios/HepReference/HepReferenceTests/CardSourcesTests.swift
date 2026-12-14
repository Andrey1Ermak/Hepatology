import XCTest
@testable import HepReference

final class CardSourcesTests: XCTestCase {
    private let registry = [
        Guideline(id: "nc_2017", title: "", society: "NASPGHAN/ESPGHAN", year: 2017, citation: "", url: nil, checked: "2026-10", supersedes: nil),
        Guideline(id: "aap_2022", title: "", society: "AAP", year: 2022, citation: "", url: nil, checked: "2026-09", supersedes: nil),
        Guideline(id: "nc_2017_b", title: "", society: "NASPGHAN/ESPGHAN", year: 2017, citation: "", url: nil, checked: "2026-11", supersedes: nil),
    ]

    private func card(code: String = "Hand-written", guidelines: [String]?) -> Card {
        Card(id: "c", title: "C", code: code, cat: .jaundice, acu: .urg, guidelines: guidelines)
    }

    func testSourceLineComesFromTheRegistryInCardOrder() {
        XCTAssertEqual(card(guidelines: ["aap_2022", "nc_2017"]).sourceLine(in: registry), "AAP 2022 · NASPGHAN/ESPGHAN 2017")
    }

    func testSameSocietyAndYearIsShownOnce() {
        XCTAssertEqual(card(guidelines: ["nc_2017", "nc_2017_b"]).sourceLine(in: registry), "NASPGHAN/ESPGHAN 2017")
    }

    func testSourceLineFallsBackToCode() {
        XCTAssertEqual(card(guidelines: nil).sourceLine(in: registry), "Hand-written")
        XCTAssertEqual(card(guidelines: ["unknown"]).sourceLine(in: registry), "Hand-written")
        XCTAssertNil(card(code: "  ", guidelines: nil).sourceLine(in: registry))
    }

    func testSourceSummaryCutsAfterTheLimitAndCountsDistinctLabels() throws {
        let many = registry + [
            Guideline(id: "easl", title: "", society: "EASL", year: 2024, citation: "", url: nil, checked: "2026-11", supersedes: nil),
            Guideline(id: "bsg", title: "", society: "BSG", year: 2018, citation: "", url: nil, checked: "2026-11", supersedes: nil),
        ]
        let c = card(guidelines: ["aap_2022", "nc_2017", "nc_2017_b", "easl", "bsg"])
        let cut = try XCTUnwrap(c.sourceSummary(in: many, limit: 2))
        XCTAssertEqual(cut.shown, "AAP 2022 · NASPGHAN/ESPGHAN 2017")
        XCTAssertEqual(cut.hidden, 2, "the duplicate NASPGHAN/ESPGHAN 2017 is not counted")
        let full = try XCTUnwrap(c.sourceSummary(in: many, limit: nil))
        XCTAssertEqual(full.shown, "AAP 2022 · NASPGHAN/ESPGHAN 2017 · EASL 2024 · BSG 2018")
        XCTAssertEqual(full.hidden, 0)
        XCTAssertEqual(c.sourceLine(in: many), full.shown)
    }

    func testSourceSummaryKeepsShortListsAndTheCodeFallbackWhole() throws {
        let fits = try XCTUnwrap(card(guidelines: ["aap_2022", "nc_2017"]).sourceSummary(in: registry, limit: 2))
        XCTAssertEqual(fits.hidden, 0)
        let fallback = try XCTUnwrap(card(code: "A · B · C · D", guidelines: nil).sourceSummary(in: registry, limit: 1))
        XCTAssertEqual(fallback.shown, "A · B · C · D")
        XCTAssertEqual(fallback.hidden, 0)
        let zero = try XCTUnwrap(card(guidelines: ["aap_2022", "nc_2017"]).sourceSummary(in: registry, limit: 0))
        XCTAssertEqual(zero.shown, "AAP 2022", "a limit below 1 still names one source")
        XCTAssertEqual(zero.hidden, 1)
    }

    /// A single paper filed under a study type is named by its first
    /// author ("Korman 2008", not "Study 2008"); societies stay as they are
    /// (F-2026-12-13-2).
    func testStudyTypeSourcesAreNamedByFirstAuthor() {
        func g(_ society: String, _ citation: String) -> Guideline {
            Guideline(id: society, title: "", society: society, year: 2008, citation: citation, url: nil, checked: "2026-12", supersedes: nil)
        }
        XCTAssertEqual(g("Study", "Korman JD et al. Hepatology 2008;48:1167-1174").shortLabel, "Korman 2008")
        XCTAssertEqual(g("Systematic review", "Gualco G et al. JPGN").shortLabel, "Gualco 2008")
        XCTAssertEqual(g("Registry", "Högler W et al. BMC").shortLabel, "Högler 2008")
        XCTAssertEqual(g("Review", "Walker MD, Shane E. JAMA").shortLabel, "Walker 2008")
        XCTAssertEqual(g("Study (ChiLDReN)", "Shneider BL et al. Hepatology").shortLabel, "Shneider 2008")
        XCTAssertEqual(g("ACG", "Kwo PY et al.").shortLabel, "ACG 2008")
        XCTAssertEqual(g("Study", "").shortLabel, "Study 2008", "no citation — keep the registry's word")
        XCTAssertEqual(g("Study", "van Hasselt PM et al. Pediatrics").shortLabel, "van Hasselt 2008")
        XCTAssertEqual(g("Cochrane review", "Smith A et al.").shortLabel, "Smith 2008")
        XCTAssertEqual(g("Study", "\"Quoted\" title").shortLabel, "Study 2008", "not a name — keep the registry's word")
        XCTAssertEqual(g("Study", "X et al.").shortLabel, "Study 2008", "one letter is not a surname")
    }

    func testCheckedIsTheOldestSourceMonth() {
        XCTAssertEqual(card(guidelines: ["nc_2017", "aap_2022", "nc_2017_b"]).checkedLabel(in: registry), "Checked 09/2026")
    }

    func testCheckedIsAbsentWithoutSourcesOrWithABadDate() {
        XCTAssertNil(card(guidelines: nil).checkedLabel(in: registry))
        let bad = [Guideline(id: "x", title: "", society: "S", year: 2020, citation: "", url: nil, checked: "Oct 2026", supersedes: nil)]
        XCTAssertNil(card(guidelines: ["x"]).checkedLabel(in: bad))
    }

    func testStudyDaysNameTheTopicWhenKnown() throws {
        let plan = try JSONDecoder().decode([PlanBlock].self, from: Data(#"[{"block":2,"title":"T","start":"2026-10-12","days":[{"day":1,"topic":"Definitions","cards":[]}]}]"#.utf8))
        let card = Card(id: "c", title: "C", code: "", cat: .jaundice, acu: .urg, plan: [PlanRef(block: 2, days: [1, 3]), PlanRef(block: 9, days: [2])])
        XCTAssertEqual(card.studyDays(in: plan), ["Block 2 · Day 1 — Definitions", "Block 2 · Day 3", "Block 9 · Day 2"])
        XCTAssertEqual(Card(id: "d", title: "D", code: "", cat: .ref, acu: .ref).studyDays(in: plan), [])
    }

    func testAgeLabelsMatchTheBands() {
        XCTAssertEqual(AgeBand.allCases.map(\.label), ["0–28 d", "1–12 mo", "1–10 y", "11–18 y"])
    }
}
