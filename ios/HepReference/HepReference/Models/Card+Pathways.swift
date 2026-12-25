import Foundation

extension Card {
    /// Every pathway the card can show — `pathway` blocks and each
    /// `age_switch` branch — in reading order, each id once. Shared by
    /// `LinkIndex` and the integrity gate so neither misses a branch.
    var pathIds: [String] {
        var seen = Set<String>()
        return blocks.flatMap { block -> [String] in
            switch block {
            case .pathway(let b): [b.pathId]
            case .ageSwitch(let b): b.options.map(\.pathId)
            default: []
            }
        }
        .filter { seen.insert($0).inserted }
    }
}

extension Card {
    /// The `key` blocks' ids, in reading order.
    var keyIds: [String] {
        blocks.compactMap { if case .key(let b) = $0 { b.keyId } else { nil } }
    }

    /// Whether `block` is drawn on this card: its type is not hidden
    /// (`Block.isShown`). An algorithm card's "Why" text follows
    /// `FeatureFlags.showsWhy` (F-2026-12-12-4). The old rollback beside the
    /// key — "Red flags" note, `age_switch`, `pathway` — was removed from the
    /// content at the v0.2 audit (D-2026-12-25-1); the integrity gate keeps
    /// it from coming back on a keyed card.
    func shows(_ block: Block) -> Bool {
        guard block.isShown else { return false }
        switch block {
        case .text where cat != .ref && CardAnatomy.section(named: block.displayHeading?.replacingOccurrences(of: "\u{2019}", with: "'")) == "Why":
            return FeatureFlags.showsWhy
        default: return true
        }
    }

    /// The blocks drawn on this card, in order.
    var shownBlocks: [Block] { blocks.filter(shows) }
}

extension Block {
    /// The old §3.3 "Red flags" section as a note (kept for cards without a
    /// key and for the integrity tests): a crit note titled exactly
    /// "Red flags" (the integrity gate holds every algorithm card to that
    /// title). Other crit notes are warnings inside a section and stay.
    var isRedFlags: Bool {
        if case .note(let b) = self { b.k == .crit && b.h == "Red flags" } else { false }
    }
}
