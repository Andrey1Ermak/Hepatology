import SwiftUI

/// Shared optional heading (`h`) rendered above a block's content — the
/// lesson cards' heading (CLAUDE.md §12.3): `hepSectionHeading` in ink, as
/// authored (no forced caps). `CollapsibleSection`'s title uses the same
/// treatment so blocks and pathway sections read as one family. A heading
/// that names an anatomy section gets its maroon roman numeral (§12.3); the card's only section shows
/// no heading at all (F-2027-01-01-1).
struct BlockHeading: View {
    let text: String?
    @Environment(\.anatomyNumbering) private var numbering

    var body: some View {
        if let text, !numbering.hidesHeading(text) {
            HStack(alignment: .firstTextBaseline, spacing: Spacing.s) {
                if let number = numbering.numeral(for: text) {
                    // Decorative: VoiceOver reads the heading, not "V".
                    SectionNumberBadge(text: number)
                        .accessibilityHidden(true)
                }
                Text(text)
                    .font(.hepSectionHeading)
                    .foregroundStyle(Color.hepInk)
                    .accessibilityAddTraits(.isHeader)
            }
        }
    }
}
