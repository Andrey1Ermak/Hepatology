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
    /// (`Block.isShown`), and — when the card has a dichotomous key and
    /// `FeatureFlags.showsDecisionKeys` is on — it is not one of the blocks
    /// the key replaces: the `age_switch`/`pathway` blocks and the
    /// "Red flags" note, whose every line the key now carries — most in its
    /// first step, "Is the child sick?" (F-2026-12-04-5, D-2026-12-12-1). With the flag off the key itself is
    /// hidden instead, and the red flags come back with the old pathways.
    /// An algorithm card's "Why" text follows `FeatureFlags.showsWhy`
    /// (F-2026-12-12-4).
    func shows(_ block: Block) -> Bool {
        guard block.isShown else { return false }
        let keyReplaces = !keyIds.isEmpty && FeatureFlags.showsDecisionKeys
        switch block {
        case .key: return FeatureFlags.showsDecisionKeys
        case .pathway, .ageSwitch: return !keyReplaces
        case .note where block.isRedFlags: return !keyReplaces
        case .text where cat != .ref && CardAnatomy.section(named: block.displayHeading?.replacingOccurrences(of: "\u{2019}", with: "'")) == "Why":
            return FeatureFlags.showsWhy
        default: return true
        }
    }

    /// The blocks drawn on this card, in order.
    var shownBlocks: [Block] { blocks.filter(shows) }
}

extension Block {
    /// The §3.3 "Red flags" section as a note: a crit note titled exactly
    /// "Red flags" (the integrity gate holds every algorithm card to that
    /// title). Other crit notes are warnings inside a section and stay.
    var isRedFlags: Bool {
        if case .note(let b) = self { b.k == .crit && b.h == "Red flags" } else { false }
    }
}
