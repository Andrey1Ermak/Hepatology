import SwiftUI

/// The page title, styled as a lesson slide's title block (CLAUDE.md §12.3):
/// kicker (maroon category number + category in blue caps) → title in navy
/// Heavy caps → source line in italic with the oldest "Checked" month →
/// age chips and the editorial status → double rule. The source line, the
/// age chips and the status sit behind `FeatureFlags` (F-2026-12-12-5);
/// while the sources are off they close the card instead
/// (`CardSourcesFooter`). Deliberately not a
/// `SectionCard` — it is the page heading, not another block in the scroll.
/// Sits inside `CardDetailView`'s fixed header, which paints the background.
struct CardHeaderView: View {
    let card: Card
    @Environment(Registry.self) private var registry: Registry?

    /// Sources named before "+N more"; the rest open on tap (D-2026-12-03-1).
    static let sourceLimit = 3

    @State private var showsAllSources = false

    private var guidelines: [Guideline] { registry?.guidelines ?? [] }

    /// "NASPGHAN/ESPGHAN 2017 · AAP 2022 · EASL 2024 +5 more · Checked 10/2026"
    /// — freshness stays visible (§3.2) on the same line as the sources it
    /// dates, collapsed or not. `checkedLabel` needs a resolved source, so
    /// it never appears without a summary.
    private var sourceLine: (text: Text, spoken: String, hidden: Int)? {
        guard let summary = card.sourceSummary(in: guidelines, limit: showsAllSources ? nil : Self.sourceLimit)
        else { return nil }
        let checked = card.checkedLabel(in: guidelines)
        var text = Text(summary.shown)
        var spoken = summary.shown.replacingOccurrences(of: " · ", with: ", ")
        if summary.hidden > 0 {
            text = text + Text(" +\(summary.hidden) more").foregroundStyle(Color.hepBlue)
            spoken += ", and \(summary.hidden) more source\(summary.hidden == 1 ? "" : "s")"
        }
        if let checked {
            text = text + Text(" · \(checked)")
            spoken += ". \(checked)"
        }
        return (text, spoken, summary.hidden)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            KickerLine(number: RomanNumeral.string(card.cat.number), text: card.cat.displayName)
            Text(card.title)
                .hepTitleStyle()
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            if FeatureFlags.showsHeaderSources, let sourceLine {
                sourceLineView(sourceLine.text, spoken: sourceLine.spoken, collapsed: sourceLine.hidden > 0)
            }
            metaRow
        }
        .padding(.vertical, Spacing.s)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// A collapsed line is a button that opens the full list in place;
    /// once open it stays open for this visit to the card. The whole row,
    /// at least 44 pt tall, is the tap target.
    @ViewBuilder
    private func sourceLineView(_ text: Text, spoken: String, collapsed: Bool) -> some View {
        let styled = text
            .font(.hepSubtitle)
            .foregroundStyle(Color.hepMuted)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
        if collapsed {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) { showsAllSources = true }
            } label: {
                styled
                    .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(spoken)
            .accessibilityHint("Shows all sources")
            .accessibilityAddTraits(.isButton)
        } else {
            styled.accessibilityLabel(spoken)
        }
    }

    /// Age chips (pale info tint) then the status badge. Draft shows too:
    /// in the header an unreviewed card should say so (§3.2 "freshness
    /// visible"); the card-list tile keeps hiding it (D-2026-10-20-1).
    @ViewBuilder
    private var metaRow: some View {
        let ages = FeatureFlags.showsHeaderAges ? (card.ages ?? []) : []
        let status = FeatureFlags.showsHeaderStatus ? card.status : nil
        if !ages.isEmpty || status != nil {
            FlowLayout(horizontalSpacing: Spacing.xs, verticalSpacing: Spacing.xs) {
                ForEach(ages, id: \.self) { age in
                    Badge(text: age.label, tier: .ref, style: .tint, uppercase: false)
                        .accessibilityLabel("Ages \(age.spokenLabel)")
                }
                if let status {
                    Badge(text: status.label, tier: status.tier)
                        .accessibilityLabel("Status: \(status.label)")
                }
            }
        }
    }
}

private extension CardStatus {
    /// Same colors as the card-list tile's check badge; draft is neutral gray.
    var tier: Tier? {
        switch self {
        case .draft: nil
        case .reviewed: .rt
        case .approved: .ref
        }
    }
}

/// The card's sources and their oldest "Checked" month as one citation
/// line at the bottom of the card, under a thin rule (F-2026-12-12-5,
/// D-2026-12-13-1): freshness stays visible (§3.2) without crowding the
/// header. Every source is named — nothing to expand.
struct CardSourcesFooter: View {
    let card: Card
    @Environment(Registry.self) private var registry: Registry?

    private var line: String? {
        let guidelines = registry?.guidelines ?? []
        guard let summary = card.sourceSummary(in: guidelines, limit: nil) else { return nil }
        return ["Sources: " + summary.shown, card.checkedLabel(in: guidelines)]
            .compactMap { $0 }
            .joined(separator: " · ")
    }

    var body: some View {
        if let line {
            CitationFooter(citations: [line])
                .accessibilityElement(children: .combine)
                .accessibilityLabel(line.replacingOccurrences(of: " · ", with: ", "))
        }
    }
}
