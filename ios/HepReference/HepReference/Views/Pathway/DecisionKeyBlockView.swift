import SwiftUI

/// The algorithm as one dichotomous key (F-2026-12-04-7, D-2026-12-06-1):
/// one card, one question at a time. Answered steps fold into a numbered
/// trail ("1 · Is the child sick? — Well"), tap one to change that answer;
/// the open step shows what to know, the question and its answers; an
/// answer that ends the path shows its outcome — action, card, calculator.
/// Nothing branches sideways, so there are no boxes and arrows: the reader
/// walks down one column, like keying out a plant.
struct DecisionKeyBlockView: View {
    let key: DecisionKey
    let heading: String?
    /// The card showing the key — scopes the DEBUG `-hepKeyPath` argument.
    var cardId: String? = nil

    @Environment(CardSession.self) private var session: CardSession?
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
                HStack(alignment: .firstTextBaseline) {
                    BlockHeading(text: heading)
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
                ForEach(Array(trail.enumerated()), id: \.offset) { index, item in
                    AnsweredStepRow(number: index + 1, step: item.step, answer: item.option.label) {
                        choose(nil, at: index)
                    }
                    if let out = item.option.out {
                        KeyOutcomeView(outcome: out, answer: item.option.label)
                    }
                    KeyRule()
                }
                if let step = openStep {
                    OpenStepView(number: trail.count + 1, step: step) { index in
                        choose(index, at: trail.count)
                    }
                } else {
                    Text("End of the algorithm. Tap a step above to change an answer.")
                        .font(.hepCitation)
                        .foregroundStyle(Color.hepMuted)
                }
            }
        }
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

/// A step already answered: number, the step's name, the answer given.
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
    let answer: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            HStack(alignment: .firstTextBaseline, spacing: Spacing.s) {
                StepNumber(number: number)
                Text(step.h)
                    .font(.hepSectionHeading)
                    .foregroundStyle(Color.hepNavy)
                    .accessibilityAddTraits(.isHeader)
            }
            if !step.notes.isEmpty {
                KeyNotesView(notes: step.notes)
            }
            Text(CardMarkup.attributedString(step.q))
                .font(.hepBodyEmphasis)
                .foregroundStyle(Color.hepInk)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, Spacing.xs)
            if let hint = step.hint {
                Text(hint)
                    .font(.hepCitation)
                    .foregroundStyle(Color.hepMuted)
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

/// Facts inside a step or an outcome: square bullets, or a tinted callout
/// for a note with `k`.
private struct KeyNotesView: View {
    let notes: [KeyNote]
    @EnvironmentObject private var calculatorPresenter: CalculatorPresenter

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            ForEach(Array(notes.enumerated()), id: \.offset) { _, note in
                if let level = note.k {
                    callout(note, tier: level.tier)
                } else {
                    line(note)
                }
            }
        }
    }

    private func line(_ note: KeyNote) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(alignment: .top, spacing: Spacing.xs) {
                SquareBullet(color: Color.hepNavy, size: Spacing.xs, topInset: 5)
                Text(CardMarkup.attributedString(note.text))
                    .font(.hepCaption)
                    .foregroundStyle(Color.hepInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
            links(note)
                .padding(.leading, Spacing.s + Spacing.xs)
        }
    }

    private func callout(_ note: KeyNote, tier: Tier) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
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
