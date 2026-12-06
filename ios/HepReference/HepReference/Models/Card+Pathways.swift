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
    /// `FeatureFlags.showsDecisionKeys` is on — it is not one of the
    /// `age_switch`/`pathway` blocks the key replaces. With the flag off the
    /// key itself is hidden instead.
    func shows(_ block: Block) -> Bool {
        guard block.isShown else { return false }
        let hasKey = !keyIds.isEmpty
        switch block {
        case .key: return FeatureFlags.showsDecisionKeys
        case .pathway, .ageSwitch: return !(hasKey && FeatureFlags.showsDecisionKeys)
        default: return true
        }
    }

    /// The blocks drawn on this card, in order.
    var shownBlocks: [Block] { blocks.filter(shows) }
}
