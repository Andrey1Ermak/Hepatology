import SwiftUI

/// The lessons' square list marker (▪) — CLAUDE.md §12.3. A drawn square,
/// not a "▪" glyph, so its size and baseline don't drift with the font.
/// Place it in a `.top`-aligned HStack; `topInset` centers it on the first
/// line of the text beside it. Both are given at the default text size and
/// grow with Dynamic Type relative to `textStyle` — the style of that text
/// (`.body` by default; caption rows pass `.caption`) — so the square stays
/// on the first line at every size.
struct SquareBullet: View {
    var color: Color = Color.hepInk
    var size: CGFloat = 5
    var topInset: CGFloat = 7

    /// 1 at the default text size; follows the text style beside the marker.
    @ScaledMetric private var scale: CGFloat

    init(color: Color = Color.hepInk, size: CGFloat = 5, topInset: CGFloat = 7,
         relativeTo textStyle: Font.TextStyle = .body) {
        self.color = color
        self.size = size
        self.topInset = topInset
        _scale = ScaledMetric(wrappedValue: 1, relativeTo: textStyle)
    }

    var body: some View {
        let metrics = Self.metrics(size: size, topInset: topInset, scale: scale)
        Rectangle()
            .fill(color)
            .frame(width: metrics.size, height: metrics.size)
            .padding(.top, metrics.topInset)
            .accessibilityHidden(true)
    }

    /// Size and inset at a Dynamic Type scale factor: both follow the text.
    static func metrics(size: CGFloat, topInset: CGFloat, scale: CGFloat) -> (size: CGFloat, topInset: CGFloat) {
        (size * scale, topInset * scale)
    }
}
