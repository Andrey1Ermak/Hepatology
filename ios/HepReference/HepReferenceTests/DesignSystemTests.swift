import XCTest
import UIKit
import SwiftUI
@testable import HepReference

/// Guards the design system of CLAUDE.md §12: every Avenir Next face the
/// type roles use is installed and scales with Dynamic Type, every color
/// token exists in both themes, and the text/background pairs the app
/// actually draws keep ≥ 4.5:1 contrast in light and dark mode (§12.4).
final class DesignSystemTests: XCTestCase {
    private let light = UITraitCollection(userInterfaceStyle: .light)
    private let dark = UITraitCollection(userInterfaceStyle: .dark)

    func testEveryAvenirFaceIsInstalled() {
        for face in Font.AvenirFace.allCases {
            XCTAssertNotNil(UIFont(name: face.rawValue, size: 17), "\(face.rawValue) must be available on iOS")
        }
    }

    func testAvenirScalesWithDynamicType() {
        let base = UIFont(name: Font.AvenirFace.heavy.rawValue, size: 20)!
        let metrics = UIFontMetrics(forTextStyle: .title3)
        let small = metrics.scaledFont(for: base, compatibleWith: UITraitCollection(preferredContentSizeCategory: .small))
        let huge = metrics.scaledFont(for: base, compatibleWith: UITraitCollection(preferredContentSizeCategory: .accessibilityExtraExtraExtraLarge))
        XCTAssertGreaterThan(huge.pointSize, small.pointSize)
    }

    func testEveryColorTokenExists() {
        let names = ["ink", "brandAccent", "blue", "maroon", "muted", "surface", "appBackground", "card",
                     "crit", "critTint", "urg", "urgTint", "ok", "okTint", "info", "infoTint", "gap",
                     "onSolid", "onBright", "launchBackground", "rule", "scrim", "shadow"]
        for name in names {
            XCTAssertNotNil(UIColor(named: name, in: Bundle(for: CardLibrary.self), compatibleWith: nil), "missing color set \(name)")
        }
    }

    /// Text on fill pairs drawn by the app — (text, background).
    private let textPairs: [(String, String)] = [
        ("ink", "appBackground"), ("ink", "surface"), ("ink", "card"),
        ("muted", "appBackground"), ("muted", "surface"), ("muted", "card"),
        ("brandAccent", "appBackground"), ("blue", "appBackground"),
        ("ink", "critTint"), ("ink", "urgTint"), ("ink", "okTint"), ("ink", "infoTint"),
        ("onSolid", "crit"), ("onSolid", "ok"), ("onSolid", "info"), ("onSolid", "brandAccent"),
        ("onSolid", "maroon"), ("onBright", "urg"), ("onBright", "gap"),
        ("muted", "critTint"), ("muted", "urgTint"), ("muted", "okTint"), ("muted", "infoTint"),
        ("brandAccent", "card"), ("brandAccent", "surface"), ("brandAccent", "infoTint"), ("blue", "surface"), ("blue", "card"),
    ]

    func testTextContrastInBothThemes() {
        for (text, fill) in textPairs {
            for traits in [light, dark] {
                let ratio = contrast(color(text, traits), color(fill, traits))
                XCTAssertGreaterThanOrEqual(ratio, 4.5, "\(text) on \(fill) (\(traits.userInterfaceStyle == .dark ? "dark" : "light")): \(ratio)")
            }
        }
    }

    func testTierTextColorMatchesItsFill() {
        for tier in [Tier.crit, .urg, .rt, .ref] {
            for traits in [light, dark] {
                let text = UIColor(tier.onSolid).resolvedColor(with: traits)
                let fill = UIColor(tier.solid).resolvedColor(with: traits)
                XCTAssertGreaterThanOrEqual(contrast(text, fill), 4.5, "\(tier)")
            }
        }
    }

    /// §12.4: no colors "on the spot" — views draw only `Color.hep*` /
    /// `Tier` tokens. Scans the app's Swift sources (located via this file's
    /// path, so it runs wherever the repo is checked out).
    func testNoAdHocColorsInAppSources() throws {
        let appDir = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("HepReference")
        let forbidden = ["Color(.", "Color(red:", "Color(white:", "Color(hue:", "Color.black", "Color.white",
                         "Color.gray", "Color.primary", "Color.secondary", ".black.opacity", ".white.opacity",
                         "foregroundStyle(.secondary)", "foregroundStyle(.primary)", "Color(uiColor:",
                         "Color.red", "Color.blue", "Color.green", "Color.orange", "Color.yellow",
                         "foregroundStyle(.red)", "foregroundStyle(.blue)", "foregroundColor(",
                         ".system(size:", "systemFont(ofSize:",
                         // Bare system text styles bypass Avenir Next: use a Font.hep* role.
                         ".font(.largeTitle", ".font(.title", ".font(.headline", ".font(.subheadline",
                         ".font(.body", ".font(.callout", ".font(.footnote", ".font(.caption",
                         ".font(.system(", ".font(Font.", "preferredFont(forTextStyle:"]
        let files = try XCTUnwrap(FileManager.default.enumerator(at: appDir, includingPropertiesForKeys: nil))
            .compactMap { $0 as? URL }
            .filter { $0.pathExtension == "swift" }
        XCTAssertFalse(files.isEmpty, "no Swift sources found at \(appDir.path)")
        for file in files {
            // Code only: a comment may name a forbidden API to explain why it's avoided.
            let source = try String(contentsOf: file, encoding: .utf8)
                .split(separator: "\n")
                .filter { !$0.trimmingCharacters(in: .whitespaces).hasPrefix("//") }
                .joined(separator: "\n")
            for pattern in forbidden where source.contains(pattern) {
                XCTFail("\(file.lastPathComponent) uses \(pattern) — use a Color.hep* or Font.hep* token (CLAUDE.md §12.4)")
            }
        }
    }

    func testRomanNumerals() {
        XCTAssertEqual(RomanNumeral.string(1), "I")
        XCTAssertEqual(RomanNumeral.string(4), "IV")
        XCTAssertEqual(RomanNumeral.string(9), "IX")
        XCTAssertEqual(RomanNumeral.string(14), "XIV")
        XCTAssertEqual(RomanNumeral.string(26), "XXVI")
        XCTAssertNil(RomanNumeral.string(0))
        XCTAssertNil(RomanNumeral.string(40))
    }

    /// F-2026-12-04-6: numerals run I, II, III… over the sections a card
    /// shows, with no gap for a missing section; any other heading, and a
    /// repeat of a numbered section, stays unnumbered.
    func testAnatomyNumberingIsGapless() {
        let numbering = AnatomyNumbering(headings: ["Red flags", "Which child", nil, "Algorithm", "first contact", "Algorithm", "Why"])
        XCTAssertEqual(numbering.numeral(for: "Red flags"), "I")
        XCTAssertEqual(numbering.numeral(for: "Algorithm"), "II")
        XCTAssertEqual(numbering.numeral(for: "First contact"), "III")
        XCTAssertEqual(numbering.numeral(for: "why"), "IV")
        XCTAssertNil(numbering.numeral(for: "Age"))
        XCTAssertNil(numbering.numeral(for: "Which child"))
        XCTAssertNil(numbering.numeral(for: nil))
        XCTAssertEqual(numbering.numerals.count, 4)
        XCTAssertTrue(AnatomyNumbering().numerals.isEmpty)
        XCTAssertEqual(AnatomyNumbering(headings: CardAnatomy.sections).numeral(for: "Test yourself"), "IX")
        XCTAssertEqual(CardAnatomy.sections.count, 9)
    }

    /// F-2027-01-01-1: a card that shows one anatomy section (the key
    /// alone, beside unnumbered blocks) numbers nothing and hides that
    /// heading; with two sections both are numbered and headed again.
    func testLoneSectionIsNeitherNumberedNorHeaded() {
        let lone = AnatomyNumbering(headings: ["Algorithm", "ALT norms for age", nil])
        XCTAssertTrue(lone.numerals.isEmpty)
        XCTAssertEqual(lone.soleSection, "Algorithm")
        XCTAssertTrue(lone.hidesHeading("algorithm"))
        XCTAssertFalse(lone.hidesHeading("ALT norms for age"))
        XCTAssertFalse(lone.hidesHeading(nil))
        let two = AnatomyNumbering(headings: ["Algorithm", "First contact"])
        XCTAssertNil(two.soleSection)
        XCTAssertFalse(two.hidesHeading("Algorithm"))
        XCTAssertEqual(two.numeral(for: "Algorithm"), "I")
        XCTAssertFalse(AnatomyNumbering().hidesHeading("Algorithm"))
    }

    /// D-2026-12-05-1, F-2026-12-12-4: while Why, Guidelines and Test
    /// yourself are hidden, their blocks are not shown and take no number;
    /// a card with all nine sections then stops at VI.
    func testHiddenSectionsTakeNoNumber() throws {
        let json = """
        {"id": "x", "title": "X", "code": "", "cat": "labs", "acu": "rt", "tags": [], "blocks": [
          {"t": "note", "k": "crit", "h": "Red flags", "text": "a"},
          {"t": "age_switch", "h": "Age", "options": []},
          {"t": "pathway", "h": "Algorithm", "path_id": "p"},
          {"t": "workup", "h": "First contact", "groups": []},
          {"t": "list", "h": "Don't miss", "items": []},
          {"t": "text", "h": "Why", "text": "b"},
          {"t": "pearls", "items": []},
          {"t": "guideline_compare", "rows": []},
          {"t": "case", "case_ids": []}]}
        """
        let card = try JSONDecoder().decode(Card.self, from: Data(json.utf8))
        let numbering = AnatomyNumbering(card: card)
        let why = FeatureFlags.showsWhy ? 1 : 0
        XCTAssertEqual(numbering.numeral(for: "Why"), FeatureFlags.showsWhy ? "VI" : nil)
        XCTAssertEqual(numbering.numeral(for: "Pearls & pitfalls"), RomanNumeral.string(6 + why))
        XCTAssertEqual(numbering.numeral(for: "Guidelines"), FeatureFlags.showsGuidelineCompare ? RomanNumeral.string(7 + why) : nil)
        XCTAssertEqual(card.shownBlocks.count,
                       6 + why + (FeatureFlags.showsGuidelineCompare ? 1 : 0) + (FeatureFlags.showsCases ? 1 : 0))
    }

    /// Every home tile's icon exists on the deployment target.
    func testEveryCategorySymbolResolves() {
        for category in CardCategory.allCases {
            XCTAssertNotNil(UIImage(systemName: category.symbol), "\(category): \(category.symbol)")
        }
    }

    func testCategoryNumbersFollowHomeOrder() {
        XCTAssertEqual(CardCategory.jaundice.number, 1)
        XCTAssertEqual(CardCategory.ref.number, CardCategory.homeOrder.count)
    }

    // MARK: - WCAG relative luminance

    private func color(_ name: String, _ traits: UITraitCollection) -> UIColor {
        UIColor(named: name, in: Bundle(for: CardLibrary.self), compatibleWith: nil)!.resolvedColor(with: traits)
    }

    private func contrast(_ a: UIColor, _ b: UIColor) -> Double {
        let la = luminance(a), lb = luminance(b)
        return (max(la, lb) + 0.05) / (min(la, lb) + 0.05)
    }

    private func luminance(_ c: UIColor) -> Double {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        c.getRed(&r, green: &g, blue: &b, alpha: &a)
        func lin(_ v: CGFloat) -> Double {
            let v = Double(v)
            return v <= 0.03928 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b)
    }

    /// The square list marker grows with the text (c_vitamins review item 3):
    /// default size at scale 1, proportional above and below it.
    func testSquareBulletScalesWithDynamicType() {
        let base = SquareBullet.metrics(size: 5, topInset: 7, scale: 1)
        XCTAssertEqual(base.size, 5)
        XCTAssertEqual(base.topInset, 7)
        let ax = SquareBullet.metrics(size: 5, topInset: 7, scale: 2)
        XCTAssertEqual(ax.size, 10)
        XCTAssertEqual(ax.topInset, 14)
    }
}
