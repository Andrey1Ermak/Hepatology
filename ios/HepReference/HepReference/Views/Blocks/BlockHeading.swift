import SwiftUI

/// Shared optional heading (`h`) rendered above a block's content — the
/// lesson cards' heading (CLAUDE.md §12.3): `hepSectionHeading` in ink, as
/// authored (no forced caps). `CollapsibleSection`'s title uses the same
/// treatment so blocks and pathway sections read as one family. A heading
/// that names an anatomy section gets its maroon roman numeral (§12.3).
struct BlockHeading: View {
    let text: String?
    @Environment(\.numbersAnatomySections) private var numbersSections

    var body: some View {
        if let text {
            HStack(alignment: .firstTextBaseline, spacing: Spacing.s) {
                if numbersSections, let number = CardAnatomy.numeral(for: text) {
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
