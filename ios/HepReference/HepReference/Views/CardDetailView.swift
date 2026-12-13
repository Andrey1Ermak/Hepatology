import SwiftUI

struct CardDetailView: View {
    let card: Card
    /// Per-card choices (age branch); a linked card pushed on top gets its own.
    @State private var session = CardSession()
    @Environment(CardHistory.self) private var history: CardHistory?
    /// The launch arguments (`-hepAge`, `-hepScrollToBlock`) apply once,
    /// not on every return.
    @State private var didApplyLaunchArguments = false

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.l) {
                    // Hidden block types (`FeatureFlags`) are skipped; the
                    // id stays the block's index in the JSON.
                    ForEach(Array(card.blocks.enumerated()), id: \.offset) { index, block in
                        if card.shows(block) {
                            BlockView(block: block, cardId: card.id)
                                .id(index)
                        }
                    }
                    if FeatureFlags.showsCardLinks {
                        CardLinksView(card: card)
                    }
                    if !FeatureFlags.showsHeaderSources {
                        CardSourcesFooter(card: card)
                    }
                }
                .padding(Spacing.l)
            }
            .onAppear { applyLaunchArguments(proxy) }
        }
        .environment(session)
        // Gapless I, II, III… over the sections this card shows.
        .environment(\.anatomyNumbering, AnatomyNumbering(card: card))
        .background(Color.hepBackground.ignoresSafeArea())
        // Replaces the system nav bar's plain-font title entirely: the
        // card's own styled `CardHeaderView` now sits in a `safeAreaInset`
        // instead of scrolling as the body's first block, so it reads as a
        // fixed, opaque header (like the back button beside it) rather than
        // content that scrolls away.
        .safeAreaInset(edge: .top, spacing: 0) {
            fixedHeader
        }
        .toolbar(.hidden, for: .navigationBar)
        .swipeBackEnabled()
        // Also on return from a linked card: the card on screen is the
        // most recent one.
        .onAppear { history?.recordVisit(card.id) }
    }

    /// Debug builds only, for `tools/screenshot.sh`, and only on the card
    /// named by `-hepOpenCard <id>` (other cards are left alone), once:
    /// `-hepAge <neo|infant|child|teen>` picks that `age_switch` branch
    /// (`HEP_AGE`), and `-hepScrollToBlock <n>` opens the card scrolled to
    /// block n, 0-based (`HEP_SCROLL_BLOCK`), so blocks below the fold can
    /// be shown.
    private func applyLaunchArguments(_ proxy: ScrollViewProxy) {
        #if DEBUG
        guard !didApplyLaunchArguments else { return }
        didApplyLaunchArguments = true
        let args = ProcessInfo.processInfo.arguments
        func value(_ flag: String) -> String? {
            guard let i = args.firstIndex(of: flag), args.indices.contains(i + 1) else { return nil }
            return args[i + 1]
        }
        guard value("-hepOpenCard") == card.id else { return }
        if let age = value("-hepAge").flatMap(AgeBand.init(rawValue:)) {
            session.age = age
        }
        if let index = value("-hepScrollToBlock").flatMap(Int.init), card.blocks.indices.contains(index), card.shows(card.blocks[index]) {
            DispatchQueue.main.async { proxy.scrollTo(index, anchor: .top) }
        }
        #endif
    }

    /// Back button beside the title block, the lessons' double rule
    /// spanning the full width underneath.
    private var fixedHeader: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 0) {
                HeaderBackButton()
                CardHeaderView(card: card)
                if FeatureFlags.showsFavorites {
                    FavoriteButton(cardID: card.id)
                        .padding(.trailing, Spacing.s)
                }
            }
            DoubleRule()
                .padding(.horizontal, Spacing.l)
                .padding(.bottom, Spacing.xs)
        }
        // The header stays on screen while the card scrolls: at AX3–AX5 it
        // took over half the screen and broke words mid-line, so past AX1
        // it stops growing (D-2026-12-13-4). The card body keeps scaling.
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        .background(Color.hepBackground)
    }
}
