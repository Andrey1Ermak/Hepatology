import Foundation

/// Parts of the interface hidden for now at the author's request
/// (DECISIONS.md F-2026-12-04-2…4, D-2026-12-05-1). Nothing behind a flag is
/// deleted: the code, the stored data and the tests stay, and content keeps
/// being written for the hidden sections. To bring a part back, set its flag
/// to `true` — that is the only change needed.
enum FeatureFlags {
    /// Home's "Recent" row (`CardShortcutRow`). Visits are still recorded in
    /// `CardHistory`, so the row returns with real history.
    static let showsRecents = false
    /// The star in the card header (`FavoriteButton`) and Home's
    /// "Favorites" row. Stored favorites are kept untouched.
    static let showsFavorites = false
    /// `guideline_compare` blocks ("Guidelines", §3.3 row 8).
    static let showsGuidelineCompare = false
    /// `case` blocks ("Test yourself", §3.3 row 9).
    static let showsCases = false
    /// The automatic "Links" section at the end of a card (§3.3 row 10).
    static let showsCardLinks = false
    /// The algorithm as one dichotomous key (`key` block, F-2026-12-04-7,
    /// D-2026-12-06-1). On a card that has a key, the key replaces the
    /// `age_switch` and `pathway` blocks on screen; their JSON stays and is
    /// still checked. `false` shows the old pathways again.
    static let showsDecisionKeys = true
}
