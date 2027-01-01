import XCTest
@testable import HepReference

/// Reference vectors for `c_leipzig` (Ferenci 2003 items and points, as
/// reproduced in EASL CPG 2012 Table 4; bands ≥ 4 / 2–3 / ≤ 1 per
/// D-2027-01-01-1). Examples: lesson 07-04 slide 10 and 07-14 case 2.
final class LeipzigScoreTests: XCTestCase {
    private var schema: ScoreCalcSchema!

    override func setUpWithError() throws {
        schema = try XCTUnwrap(ScoreCalcSchema.load(calcId: "c_leipzig", bundle: Bundle(for: LeipzigScoreTests.self)))
    }

    /// Every item answered "absent / not done / none" unless overridden.
    private func score(_ picks: [String: String]) -> Int {
        var s: [String: String] = ["kf": "absent", "neuro": "absent", "cp": "not_done", "hemolysis": "absent",
                                   "urine": "not_done", "liver": "not_done", "atp7b": "not_done"]
        s.merge(picks) { $1 }
        return schema.total(selections: s)
    }

    func testItemsAndPointsMatchTheTable() {
        XCTAssertEqual(score([:]), 0)
        XCTAssertEqual(score(["kf": "present"]), 2)
        XCTAssertEqual(score(["neuro": "mild"]), 1)
        XCTAssertEqual(score(["neuro": "severe"]), 2)
        XCTAssertEqual(score(["cp": "low"]), 1)
        XCTAssertEqual(score(["cp": "very_low"]), 2)
        XCTAssertEqual(score(["hemolysis": "present"]), 1)
        XCTAssertEqual(score(["urine": "x1_2"]), 1)
        XCTAssertEqual(score(["urine": "over_x2"]), 2)
        XCTAssertEqual(score(["urine": "challenge"]), 2)
        XCTAssertEqual(score(["liver": "normal"]), -1, "only a normal liver copper subtracts")
        XCTAssertEqual(score(["liver": "x1_5"]), 1)
        XCTAssertEqual(score(["liver": "over_x5"]), 2)
        XCTAssertEqual(score(["liver": "rhodanine"]), 1)
        XCTAssertEqual(score(["atp7b": "one"]), 1)
        XCTAssertEqual(score(["atp7b": "two"]), 4)
        XCTAssertEqual(schema.maxScore, 15)
    }

    func testWorkedExamplesLandInTheRightBand() {
        // Two family variants alone reach 4.
        XCTAssertEqual(schema.band(for: score(["atp7b": "two"]))?.band, .hi)
        // Rings plus severe neurology reach 4 without a laboratory test.
        XCTAssertEqual(score(["kf": "present", "neuro": "severe"]), 4)
        // Ceruloplasmin < 10 + urine > 2 × ULN = 4.
        XCTAssertEqual(score(["cp": "very_low", "urine": "over_x2"]), 4)
        // 07-14 case 2: ceruloplasmin 15, urine 52 µg (ULN 40), one variant = 3 — not settled.
        let case2 = score(["cp": "low", "urine": "x1_2", "atp7b": "one"])
        XCTAssertEqual(case2, 3)
        XCTAssertEqual(schema.band(for: case2)?.band, .mid)
        // Ceruloplasmin 12 + urine 60 (ULN 40) = 2: still "more tests", never "unlikely".
        XCTAssertEqual(schema.band(for: score(["cp": "low", "urine": "x1_2"]))?.band, .mid)
        // Normal liver copper with nothing else: −1, unlikely.
        XCTAssertEqual(schema.band(for: score(["liver": "normal"]))?.band, .lo)
        XCTAssertEqual(schema.band(for: 1)?.band, .lo)
    }

    func testSchemaShowsItsSourceAndLimits() {
        XCTAssertTrue(schema.source?.contains("Ferenci") == true)
        XCTAssertTrue(schema.caution?.contains("acute liver failure") == true,
                      "the ALF warning must stay above the inputs")
    }
}
