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
    /// The "Why" section of an algorithm card (§3.3 row 6, F-2026-12-12-4).
    /// Its `text` block stays in the JSON and keeps being filled from the
    /// lessons; reference cards' own text blocks are not affected.
    static let showsWhy = false
    /// The source line under the card title ("NASPGHAN/ESPGHAN 2017 · AAP
    /// 2022 +3 more", F-2026-12-12-5). Off, the sources and the "Checked"
    /// month move to one citation line at the bottom of the card
    /// (`CardSourcesFooter`, D-2026-12-13-1).
    static let showsHeaderSources = false
    /// The Draft / Reviewed / Approved badge in the card header
    /// (F-2026-12-12-5). `status` stays in the JSON, the lists and the print
    /// views.
    static let showsHeaderStatus = false
    /// The age chips in the card header (F-2026-12-12-5). `ages` stays in
    /// the JSON for search, Study and the checks.
    static let showsHeaderAges = false
}
