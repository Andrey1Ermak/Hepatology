import SwiftUI

/// Roman numerals for section numbering, as in the lesson decks
/// (I Red flags · II Age · … · IX Test yourself; home categories I–IX).
enum RomanNumeral {
    /// `nil` outside 1...39 — the app never numbers past a few dozen.
    static func string(_ n: Int) -> String? {
        guard (1...39).contains(n) else { return nil }
        let tens = String(repeating: "X", count: n / 10)
        let ones = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX"][n % 10]
        return tens + ones
    }
}

/// The nine anatomy sections of an algorithm card (CLAUDE.md §3.3), numbered
/// like the sections of a lesson deck (§12.3).
enum CardAnatomy {
    static let sections = [
        "Red flags", "Age", "Algorithm", "First contact", "Don't miss",
        "Why", "Pearls & pitfalls", "Guidelines", "Test yourself",
    ]

    /// The canonical section title a heading names exactly
    /// (case-insensitive); `nil` for any other heading, including no heading.
    static func section(named heading: String?) -> String? {
        guard let heading = heading?.trimmingCharacters(in: .whitespaces) else { return nil }
        return sections.first { $0.caseInsensitiveCompare(heading) == .orderedSame }
    }
}

/// Which numeral each anatomy section carries on one card. Numbers run
/// I, II, III… over the sections the card actually shows, in display order,
/// with no gaps: a card without an Age switch, or with Guidelines hidden,
/// simply has fewer numbers (F-2026-12-04-6, D-2026-12-05-2). A card with
/// one section numbers nothing (F-2027-01-01-1). The empty
/// numbering — reference cards, any view outside a card — numbers nothing.
struct AnatomyNumbering: Equatable {
    /// Canonical section title → numeral.
    private(set) var numerals: [String: String] = [:]
    /// The card's only anatomy section, when it shows just one (an
    /// algorithm card whose sections all live in the key): it is neither
    /// numbered nor headed — "I Algorithm" alone says nothing
    /// (F-2027-01-01-1).
    private(set) var soleSection: String?

    init() {}

    /// Numbers the anatomy sections among `headings`, in order; other
    /// headings (and repeats of a section already numbered) are skipped.
    init(headings: [String?]) {
        for heading in headings {
            guard let section = CardAnatomy.section(named: heading), numerals[section] == nil,
                  let numeral = RomanNumeral.string(numerals.count + 1)
            else { continue }
            numerals[section] = numeral
        }
        if numerals.count == 1 {
            soleSection = numerals.keys.first
            numerals = [:]
        }
    }

    /// The numbering of a card as shown: algorithm cards only, hidden
    /// blocks skipped (`Card.shows(_:)`).
    init(card: Card) {
        guard card.cat != .ref else { self.init(); return }
        self.init(headings: card.shownBlocks.map(\.displayHeading))
    }

    /// Whether a heading names the card's only section, and so is not shown.
    func hidesHeading(_ heading: String?) -> Bool {
        guard let soleSection else { return false }
        return CardAnatomy.section(named: heading) == soleSection
    }

    /// The numeral for a heading that names a numbered section; `nil` otherwise.
    func numeral(for heading: String?) -> String? {
        CardAnatomy.section(named: heading).flatMap { numerals[$0] }
    }
}

private struct AnatomyNumberingKey: EnvironmentKey {
    static let defaultValue = AnatomyNumbering()
}

extension EnvironmentValues {
    /// Set by CardDetailView for the card on screen: only an algorithm
    /// card's §3.3 headings carry numerals. Reference cards reuse headings
    /// like "Guidelines" freely, and a lone numeral there would number nothing.
    var anatomyNumbering: AnatomyNumbering {
        get { self[AnatomyNumberingKey.self] }
        set { self[AnatomyNumberingKey.self] = newValue }
    }
}

/// The maroon numbered badge that opens a lesson slide's kicker line.
struct SectionNumberBadge: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.hepKicker)
            .foregroundStyle(Color.hepOnSolid)
            .padding(.horizontal, Spacing.s)
            .padding(.vertical, 3)
            .frame(minWidth: 28)
            .background(Color.hepMaroon, in: RoundedRectangle(cornerRadius: 2))
            .fixedSize()
            .hepElevated()
    }
}

/// Kicker line: optional maroon numbered badge, then small blue caps.
struct KickerLine: View {
    var number: String? = nil
    let text: String

    var body: some View {
        HStack(spacing: Spacing.s) {
            if let number {
                SectionNumberBadge(text: number)
            }
            Text(text)
                .hepKickerStyle()
        }
        .accessibilityElement(children: .combine)
    }
}

/// The back chevron beside a fixed screen header (card, category): navy,
/// scaled with Dynamic Type, never smaller than a 44 pt target. Screens
/// hide the system bar to keep their lesson-style header, so they share
/// this one button instead of each drawing their own.
struct HeaderBackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button(action: { dismiss() }) {
            Image(systemName: "chevron.left")
                .font(.hepBodyEmphasis)
                .imageScale(.large)
                .foregroundStyle(Color.hepNavy)
                .frame(minWidth: 44, minHeight: 44)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Back")
    }
}

/// The lessons' title underline: a 2 pt rule, a 2 pt gap, a 0.5 pt rule.
struct DoubleRule: View {
    var body: some View {
        VStack(spacing: 2) {
            Rectangle().fill(Color.hepInk).frame(height: 2)
            Rectangle().fill(Color.hepInk).frame(height: 0.5)
        }
        .accessibilityHidden(true)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: Spacing.xs) {
        KickerLine(number: "I", text: "Jaundice & Cholestasis")
        Text("Cholestasis 0–3 Months").hepTitleStyle()
        Text("NASPGHAN/ESPGHAN 2017 · AAP 2022").font(.hepSubtitle).foregroundStyle(Color.hepMuted)
        DoubleRule()
    }
    .padding()
}
