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
/// I–IX like the sections of a lesson deck (§12.3). The number belongs to the
/// section, not to its position on a given card: a card without an Age switch
/// still shows "III" on its Algorithm, so the same section always carries the
/// same numeral across cards. An age-switch card has no separate Algorithm
/// heading (its trees sit under "Age"), so it reads I, II, IV… — the tree
/// is part of section II there (D-2026-12-04-2).
enum CardAnatomy {
    static let sections = [
        "Red flags", "Age", "Algorithm", "First contact", "Don't miss",
        "Why", "Pearls & pitfalls", "Guidelines", "Test yourself",
    ]

    /// Numeral for a block heading that names an anatomy section exactly
    /// (case-insensitive); `nil` for any other heading, including no heading —
    /// reference cards and sub-headings stay unnumbered.
    static func numeral(for heading: String?) -> String? {
        guard let heading = heading?.trimmingCharacters(in: .whitespaces),
              let index = sections.firstIndex(where: {
                  $0.caseInsensitiveCompare(heading) == .orderedSame
              })
        else { return nil }
        return RomanNumeral.string(index + 1)
    }
}

private struct NumbersAnatomySectionsKey: EnvironmentKey {
    static let defaultValue = false
}

extension EnvironmentValues {
    /// True inside an algorithm card (CardDetailView, any category but
    /// Reference): only there do the §3.3 headings carry I–IX. Reference
    /// cards reuse headings like "Guidelines" freely, and a lone "VIII" on a
    /// reference card would number nothing.
    var numbersAnatomySections: Bool {
        get { self[NumbersAnatomySectionsKey.self] }
        set { self[NumbersAnatomySectionsKey.self] = newValue }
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
