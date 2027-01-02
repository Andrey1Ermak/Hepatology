import SwiftUI
import UIKit

/// The algorithm as one dichotomous key (F-2026-12-04-7, D-2026-12-06-1):
/// one card, one question at a time. Answered steps fold into a numbered
/// trail ("1 · Is the child sick? — Well"), tap one to change that answer;
/// the open step shows its question, what to know and its answers; an
/// answer that ends the path shows its outcome — action, card, calculator.
/// Nothing branches sideways, so there are no boxes and arrows: the reader
/// walks down one column, like keying out a plant.
struct DecisionKeyBlockView: View {
    let key: DecisionKey
    let heading: String?
    /// The card showing the key — scopes the DEBUG `-hepKeyPath` argument.
    var cardId: String? = nil

    @Environment(CardSession.self) private var session: CardSession?
    @Environment(\.anatomyNumbering) private var numbering
    /// Index of the chosen answer at each step along the path.
    @State private var picks: [Int] = []
    @State private var didApplyInitialState = false

    /// The answered steps in order, each with its chosen answer.
    private var trail: [(step: KeyStep, option: KeyOption)] {
        var result: [(KeyStep, KeyOption)] = []
        var current = key.step(key.start)
        for pick in picks {
            guard let step = current, step.options.indices.contains(pick) else { break }
            let option = step.options[pick]
            result.append((step, option))
            current = option.next.flatMap(key.step)
        }
        return result
    }

    /// The step waiting for an answer; nil once the path has ended.
    private var openStep: KeyStep? {
        guard let last = trail.last else { return key.step(key.start) }
        return last.option.next.flatMap(key.step)
    }

    var body: some View {
        let trail = self.trail
        SectionCard(background: Color.hepCard, stripe: Color.hepNavy) {
            VStack(alignment: .leading, spacing: Spacing.m) {
                // The card's only section needs no "I Algorithm" heading
                // (F-2027-01-01-1); the row stays for "Start over".
                let showsHeading = !numbering.hidesHeading(heading)
                if showsHeading || !picks.isEmpty {
                    HStack(alignment: .firstTextBaseline) {
                        if showsHeading {
                            BlockHeading(text: heading)
                        }
                        Spacer(minLength: Spacing.s)
                        if !picks.isEmpty {
                            Button("Start over") { choose(nil, at: 0) }
                                .font(.hepTag)
                                .foregroundStyle(Color.hepBlue)
                                .frame(minHeight: 44)
                                .contentShape(Rectangle())
                                .buttonStyle(.plain)
                        }
                    }
                }
                // Identity = step and chosen answer, so a row's folded or
                // open lists never carry over to another step or answer.
                ForEach(Array(trail.enumerated()), id: \.offset) { index, item in
                  Group {
                    AnsweredStepRow(number: index + 1, step: item.step, answer: item.option.label) {
                        choose(nil, at: index)
                    }
                    if let out = item.option.out {
                        KeyOutcomeView(outcome: out, answer: item.option.label)
                    }
                    KeyRule()
                  }
                  .id("\(item.step.id)#\(picks[index])")
                }
                if let step = openStep {
                    OpenStepView(number: trail.count + 1, step: step, isFirst: trail.isEmpty) { index in
                        choose(index, at: trail.count)
                    }
                    .id(step.id)
                } else {
                    Text("End of the algorithm. Tap a step above to change an answer.")
                        .font(.hepCitation)
                        .foregroundStyle(Color.hepMuted)
                }
                // The answered path's orders, shown only when they add to
                // the last list on screen (one outcome's orders alone are
                // already visible just above).
                let soFar = DecisionKey.ordersAlong(trail)
                let lastShown = trail.last?.option.out?.orders.reduce(0) { $0 + $1.items.count } ?? 0
                if soFar.reduce(0, { $0 + $1.items.count }) > lastShown {
                    KeyOrdersView(groups: soFar, title: "Orders so far", copyLabel: "Copy all")
                        // A new path is a new list: reset its open state.
                        .id(picks)
                }
            }
        }
        // VoiceOver still names the block when its heading is hidden (a
        // shown heading already reads as the header).
        .modifier(HiddenHeadingLabel(label: numbering.hidesHeading(heading) ? heading ?? "Algorithm" : nil))
        .animation(.easeOut(duration: 0.2), value: picks)
        .onAppear(perform: applyInitialState)
        // `-hepAge` (and any age set before this view) may land after onAppear.
        .onChange(of: session?.age) { preselectAge() }
    }

    /// Answers step `position` with `index`, dropping every later answer;
    /// `nil` reopens that step.
    private func choose(_ index: Int?, at position: Int) {
        // The step being answered, read before `picks` changes.
        let step = position == 0 ? key.step(key.start) : trail[position - 1].option.next.flatMap(key.step)
        var next = Array(picks.prefix(position))
        if let index { next.append(index) }
        picks = next
        // An age answer drives the card's other age-aware blocks; reopening
        // the age question clears it.
        guard let step, step.options.contains(where: { $0.age != nil }) else { return }
        if let index, step.options.indices.contains(index) {
            session?.age = step.options[index].age
        } else if index == nil {
            session?.age = nil
        }
    }

    /// An age already chosen on the card (or `-hepAge` in screenshots)
    /// answers an opening age question while nothing is answered yet.
    /// DEBUG `-hepKeyPath 0,2,1` (`HEP_KEY_PATH`) answers the key from its
    /// first step — age included — on the card named by `-hepOpenCard`.
    private func applyInitialState() {
        preselectAge()
        guard !didApplyInitialState else { return }
        didApplyInitialState = true
        #if DEBUG
        let args = ProcessInfo.processInfo.arguments
        func value(_ flag: String) -> String? {
            guard let i = args.firstIndex(of: flag), args.indices.contains(i + 1) else { return nil }
            return args[i + 1]
        }
        if value("-hepOpenCard") == cardId, let path = value("-hepKeyPath") {
            picks = path.split(separator: ",").compactMap { Int($0) }
        }
        #endif
    }

    private func preselectAge() {
        guard picks.isEmpty, let age = session?.age, let first = key.step(key.start),
              let index = first.options.firstIndex(where: { $0.age == age }) else { return }
        picks = [index]
    }
}

/// Names the key block for VoiceOver when its visible heading is hidden
/// (F-2027-01-01-1); with no label the block is left as it is.
private struct HiddenHeadingLabel: ViewModifier {
    let label: String?

    func body(content: Content) -> some View {
        if let label {
            content
                .accessibilityElement(children: .contain)
                .accessibilityLabel(label)
        } else {
            content
        }
    }
}

/// A numbered disc — the key's step number, navy like the lessons' section marks.
private struct StepNumber: View {
    let number: Int
    var filled: Bool = true

    @ScaledMetric(relativeTo: .caption) private var diameter: CGFloat = 22

    var body: some View {
        Text("\(number)")
            .font(.hepTag)
            .monospacedDigit()
            .foregroundStyle(filled ? Color.hepOnSolid : Color.hepNavy)
            .frame(width: diameter, height: diameter)
            .background(Circle().fill(filled ? Color.hepNavy : Color.clear))
            .overlay(Circle().strokeBorder(Color.hepNavy, lineWidth: 1.5))
            .accessibilityHidden(true)
    }
}

/// A step already answered: number, the step's question, the answer given.
/// Tapping reopens the step.
private struct AnsweredStepRow: View {
    let number: Int
    let step: KeyStep
    let answer: String
    let reopen: () -> Void

    var body: some View {
        Button(action: reopen) {
            HStack(alignment: .top, spacing: Spacing.s) {
                StepNumber(number: number, filled: false)
                VStack(alignment: .leading, spacing: 2) {
                    Text(step.h)
                        .font(.hepCaption)
                        .foregroundStyle(Color.hepMuted)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(CardMarkup.attributedString(answer))
                        .font(.hepCaptionBold)
                        .foregroundStyle(Color.hepInk)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: Spacing.s)
                Image(systemName: "arrow.uturn.backward")
                    .font(.hepIconSmall)
                    .foregroundStyle(Color.hepBlue)
                    .padding(.top, 2)
            }
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Step \(number), \(step.h): \(CardMarkup.plainText(answer))")
        .accessibilityHint("Change this answer")
    }
}

/// The step waiting for an answer.
private struct OpenStepView: View {
    let number: Int
    let step: KeyStep
    /// The key's first step: orders there are what to send now, so they
    /// start open (F-2026-12-12-1). No key has first-step orders yet.
    var isFirst = false
    let answer: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            // One line: number and the question (F-2027-01-01-2).
            HStack(alignment: .firstTextBaseline, spacing: Spacing.s) {
                StepNumber(number: number)
                Text(step.h)
                    .font(.hepSectionHeading)
                    .foregroundStyle(Color.hepNavy)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityAddTraits(.isHeader)
            }
            if !step.notes.isEmpty {
                KeyNotesView(notes: step.notes)
            }
            if !step.orders.isEmpty {
                KeyOrdersView(groups: step.orders, startsExpanded: isFirst)
            }
            if let hint = step.hint {
                Text(hint)
                    .font(.hepCitation)
                    .foregroundStyle(Color.hepMuted)
                    .padding(.top, Spacing.xs)
            }
            VStack(spacing: Spacing.s) {
                ForEach(Array(step.options.enumerated()), id: \.offset) { index, option in
                    KeyAnswerButton(option: option) { answer(index) }
                }
            }
        }
    }
}

/// One answer: full width, equal weight, a trailing chevron. A left bar in
/// the urgency color of the outcome it leads to, so "call now" answers
/// stand out before they are tapped (VoiceOver hears the urgency too).
private struct KeyAnswerButton: View {
    let option: KeyOption
    let action: () -> Void

    private var tier: Tier? { option.out?.kind?.tier }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.s) {
                Text(CardMarkup.attributedString(option.label))
                    .font(.hepCaption)
                    .foregroundStyle(Color.hepInk)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: Spacing.xs)
                Image(systemName: "chevron.right")
                    .font(.hepIconSmall)
                    .foregroundStyle(Color.hepNavy)
            }
            .padding(.vertical, Spacing.s)
            .padding(.leading, Spacing.m)
            .padding(.trailing, Spacing.s)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(Color.hepSurface)
            .overlay(alignment: .leading) {
                (tier?.solid ?? Color.clear).frame(width: 4)
            }
            .clipShape(RoundedRectangle(cornerRadius: Radius.small))
            .overlay(RoundedRectangle(cornerRadius: Radius.small).strokeBorder(Color.hepRule, lineWidth: 1))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel([CardMarkup.plainText(option.label), option.out?.kind?.spokenUrgency].compactMap { $0 }.joined(separator: ", "))
    }
}

/// Where an answer lands: the action in the urgency color, its notes,
/// then the calculator and card it hands off to.
private struct KeyOutcomeView: View {
    let outcome: KeyOutcome
    let answer: String
    @EnvironmentObject private var calculatorPresenter: CalculatorPresenter

    private var tier: Tier? { outcome.kind?.tier }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            HStack(alignment: .top, spacing: Spacing.s) {
                Image(systemName: "arrow.turn.down.right")
                    .font(.hepIconSmall)
                    .foregroundStyle(tier?.solid ?? Color.hepNavy)
                    .padding(.top, 3)
                    .accessibilityHidden(true)
                Text(CardMarkup.attributedString(outcome.text))
                    .font(.hepCaptionBold)
                    .foregroundStyle(Color.hepInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !outcome.notes.isEmpty {
                KeyNotesView(notes: outcome.notes)
            }
            if !outcome.orders.isEmpty {
                KeyOrdersView(groups: outcome.orders)
            }
            if outcome.linkCalcId != nil || outcome.linkCardId != nil {
                FlowLayout {
                    if let calc = outcome.linkCalcId {
                        CalculateButton(title: outcome.linkLabel ?? answer) {
                            calculatorPresenter.present(calcId: calc, title: outcome.linkLabel ?? CardMarkup.plainText(answer))
                        }
                    }
                    if let card = outcome.linkCardId {
                        CardLinkButton(cardId: card)
                    }
                }
            }
        }
        .padding(Spacing.m)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tier?.tint ?? Color.hepSurface)
        .overlay(alignment: .leading) {
            (tier?.solid ?? Color.hepNavy).frame(width: 4)
        }
        .clipShape(RoundedRectangle(cornerRadius: Radius.small))
        .accessibilityElement(children: .contain)
        .accessibilityHint(outcome.kind?.spokenUrgency ?? "")
    }
}

/// Facts inside a step or an outcome: square bullets; a tinted callout
/// for `crit`/`warn`/`info`; an amber "Don't miss" callout; pitfalls as
/// tiled lines, always visible — they change what is done here
/// (F-2026-12-12-3); pearls, which teach rather than steer, folded
/// under one "Pearls · N" row.
private struct KeyNotesView: View {
    let notes: [KeyNote]
    @EnvironmentObject private var calculatorPresenter: CalculatorPresenter
    @State private var showsPearls = false

    private var pearls: [KeyNote] { notes.filter { $0.k == .pearl } }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            ForEach(Array(notes.enumerated()), id: \.offset) { _, note in
                switch note.k {
                case .none: line(note)
                case .pearl: EmptyView()
                case .pitfall: teaching(note, kind: .pitfall)
                case .dontmiss: callout(note, tier: .urg, tag: "Don't miss")
                case .some(let kind): callout(note, tier: kind.calloutTier ?? .ref, tag: nil)
                }
            }
            if !pearls.isEmpty {
                pearlsFold
            }
        }
    }

    private var pearlsFold: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            DisclosureRow(symbol: PearlKind.pearl.symbol,
                          title: pearls.count == 1 ? "Pearl" : "Pearls · \(pearls.count)",
                          isExpanded: $showsPearls)
                .accessibilityLabel(pearls.count == 1 ? "Pearl" : "\(pearls.count) pearls")
            if showsPearls {
                ForEach(Array(pearls.enumerated()), id: \.offset) { _, note in
                    teaching(note, kind: .pearl)
                }
            }
        }
    }

    private func line(_ note: KeyNote) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(alignment: .top, spacing: Spacing.xs) {
                SquareBullet(color: Color.hepNavy, size: Spacing.xs, topInset: 5, relativeTo: .caption)
                Text(CardMarkup.attributedString(note.text))
                    .font(.hepCaption)
                    .foregroundStyle(Color.hepInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            links(note)
                .padding(.leading, Spacing.s + Spacing.xs)
        }
    }

    private func callout(_ note: KeyNote, tier: Tier, tag: String?) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            if let tag {
                Text(tag)
                    .font(.hepTag)
                    .textCase(.uppercase)
                    .foregroundStyle(Color.hepInk)
                    .accessibilityHidden(true)
            }
            Text(CardMarkup.attributedString(note.text))
                .font(.hepCaption)
                .foregroundStyle(Color.hepInk)
                .fixedSize(horizontal: false, vertical: true)
            links(note)
        }
        .padding(Spacing.s)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tier.tint)
        .overlay(alignment: .leading) { tier.solid.frame(width: 3) }
        .clipShape(RoundedRectangle(cornerRadius: Radius.small))
        .accessibilityElement(children: .combine)
        .accessibilityLabel([tag, CardMarkup.plainText(note.text)].compactMap { $0 }.joined(separator: ": "))
    }

    /// A pearl or pitfall: the `pearls` block's tile, then the line.
    private func teaching(_ note: KeyNote, kind: PearlKind) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(alignment: .top, spacing: Spacing.s) {
                PearlTile(kind: kind)
                Text(CardMarkup.attributedString(note.text))
                    .font(.hepCaption)
                    .foregroundStyle(Color.hepInk)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(kind.spokenName): \(CardMarkup.plainText(note.text))")
            links(note)
                .padding(.leading, Spacing.l + Spacing.xs)
        }
    }

    @ViewBuilder
    private func links(_ note: KeyNote) -> some View {
        if note.linkCalcId != nil || note.linkCardId != nil {
            FlowLayout {
                if let calc = note.linkCalcId {
                    CalculateButton(title: note.linkLabel ?? note.text) {
                        calculatorPresenter.present(calcId: calc, title: note.linkLabel ?? CardMarkup.plainText(note.text))
                    }
                }
                if let card = note.linkCardId {
                    CardLinkButton(cardId: card)
                }
            }
        }
    }
}

/// The pearl / pitfall marker of the `pearls` block, at key size.
private struct PearlTile: View {
    let kind: PearlKind
    @ScaledMetric(relativeTo: .caption2) private var side: CGFloat = 18

    var body: some View {
        Image(systemName: kind.symbol)
            .font(.hepIconSmall)
            .foregroundStyle(kind.tier.onSolid)
            .frame(width: side, height: side)
            .background(kind.tier.solid)
            .clipShape(RoundedRectangle(cornerRadius: Radius.small))
            .accessibilityHidden(true)
    }
}

/// A 44-pt row that folds a group open: glyph, title, chevron.
private struct DisclosureRow: View {
    let symbol: String
    let title: String
    @Binding var isExpanded: Bool

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) { isExpanded.toggle() }
        } label: {
            HStack(spacing: Spacing.s) {
                Image(systemName: symbol)
                    .font(.hepIconSmall)
                    .foregroundStyle(Color.hepNavy)
                    .accessibilityHidden(true)
                Text(title)
                    .font(.hepTag)
                    .textCase(.uppercase)
                    .foregroundStyle(Color.hepNavy)
                Spacer(minLength: Spacing.xs)
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .font(.hepIconSmall)
                    .foregroundStyle(Color.hepNavy)
                    .accessibilityHidden(true)
            }
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityValue(isExpanded ? "Expanded" : "Collapsed")
        .accessibilityHint(isExpanded ? "Hides the list" : "Shows the list")
    }
}

/// Tests to send at a step or outcome — the former "First contact"
/// section, now where each order is decided (F-2026-12-12-1). A folded
/// "Orders · N" row with a test-tube glyph; open, the groups with square
/// bullets and a Copy button (plain text, `WorkupBlock.copyText`). Pale
/// info tint with a navy bar, as the First contact stripe was.
struct KeyOrdersView: View {
    let groups: [WorkupGroup]
    var title: String = "Orders"
    var copyLabel: String = "Copy"
    @State private var isExpanded: Bool
    @State private var copiedCount = 0
    @State private var showCopied = false

    init(groups: [WorkupGroup], title: String = "Orders", copyLabel: String = "Copy", startsExpanded: Bool = false) {
        self.groups = groups
        self.title = title
        self.copyLabel = copyLabel
        self._isExpanded = State(initialValue: startsExpanded || KeyOrdersView.debugExpanded)
    }

    /// DEBUG `-hepExpandOrders` (`HEP_EXPAND_ORDERS`) opens every list,
    /// for screenshots.
    private static var debugExpanded: Bool {
        #if DEBUG
        ProcessInfo.processInfo.arguments.contains("-hepExpandOrders")
        #else
        false
        #endif
    }

    private var count: Int { groups.reduce(0) { $0 + $1.items.count } }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            DisclosureRow(symbol: "testtube.2", title: "\(title) · \(count)", isExpanded: $isExpanded)
                .accessibilityLabel("\(title), \(count) item\(count == 1 ? "" : "s")")
            if isExpanded {
                ForEach(Array(groups.enumerated()), id: \.offset) { _, group in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(CardMarkup.attributedString(group.label))
                            .font(.hepCaptionBold)
                            .foregroundStyle(Color.hepBlue)
                            .fixedSize(horizontal: false, vertical: true)
                            .accessibilityAddTraits(.isHeader)
                        ForEach(Array(group.items.enumerated()), id: \.offset) { _, item in
                            HStack(alignment: .top, spacing: Spacing.xs) {
                                SquareBullet(color: Color.hepNavy, size: Spacing.xs, topInset: 5, relativeTo: .caption)
                                Text(CardMarkup.attributedString(item))
                                    .font(.hepCaption)
                                    .foregroundStyle(Color.hepInk)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }
                copyRow
            }
        }
        .padding(.horizontal, Spacing.s)
        .padding(.bottom, isExpanded ? Spacing.s : 0)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Tier.ref.tint)
        .overlay(alignment: .leading) { Color.hepNavy.frame(width: 3) }
        .clipShape(RoundedRectangle(cornerRadius: Radius.small))
    }

    private var copyRow: some View {
        FlowLayout {
            Button(action: copy) {
                Label(copyLabel, systemImage: "doc.on.doc")
                    .font(.hepTag)
                    .textCase(.uppercase)
                    .frame(minHeight: 32)
            }
            .frame(minHeight: 44)
            .buttonStyle(.borderedProminent)
            .tint(Color.hepNavy)
            .foregroundStyle(Color.hepOnSolid)
            .accessibilityHint("Copies these orders as plain text")
            if showCopied {
                Text("Copied")
                    .font(.hepCaption)
                    .foregroundStyle(Color.hepMuted)
                    .transition(.opacity)
            }
        }
        .padding(.top, Spacing.xs)
        .sensoryFeedback(.success, trigger: copiedCount)
        .task(id: copiedCount) {
            guard copiedCount > 0 else { return }
            withAnimation { showCopied = true }
            do { try await Task.sleep(for: .seconds(1.5)) } catch { return }
            withAnimation { showCopied = false }
        }
    }

    private func copy() {
        UIPasteboard.general.string = WorkupBlock(h: nil, groups: groups).copyText()
        copiedCount += 1
        AccessibilityNotification.Announcement("Copied").post()
    }
}

/// The solid navy "Calculate" capsule used across pathways, titled with
/// what it computes.
private struct CalculateButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 3) {
                Text("Calculate")
                Image(systemName: "chevron.right")
            }
            .font(.hepTag)
            .foregroundStyle(Color.hepOnSolid)
            .padding(.horizontal, Spacing.s)
            .padding(.vertical, 3)
            .background(Color.hepNavy, in: Capsule())
            .frame(minHeight: 44)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Calculate: \(CardMarkup.plainText(title))")
    }
}

/// Hairline between answered steps.
private struct KeyRule: View {
    var body: some View {
        Color.hepRule.frame(height: 0.5)
    }
}

extension NoteLevel {
    var tier: Tier {
        switch self {
        case .crit: .crit
        case .warn: .urg
        case .info: .ref
        }
    }
}

extension PillKind {
    /// The urgency a pill's color carries, for VoiceOver (color alone is
    /// not enough — WCAG 1.4.1).
    var spokenUrgency: String {
        switch self {
        case .picu: "Most urgent"
        case .floor: "Urgent: admit or emergency"
        case .step: "Same day"
        case .dc: "Outpatient"
        }
    }
}
