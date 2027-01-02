import Foundation

/// A card's algorithm as a dichotomous key — "Is the child sick? → yes /
/// no → next question" — like an identification key in biology
/// (F-2026-12-04-7, D-2026-12-06-1). One block holds the whole algorithm,
/// the age choice included: each step asks one question about one feature,
/// each answer leads to the next step or ends in an outcome (an action, a
/// card, a calculator or "call …" — §3.2, no dead ends).
///
/// Lives in `Content/Keys/<id>.json`, referenced by a `key` block.
struct DecisionKey: Decodable {
    let id: String
    /// The id of the first step.
    let start: String
    let steps: [KeyStep]

    static func load(keyId: String, bundle: Bundle = .main) -> DecisionKey? {
        guard let url = bundle.url(forResource: keyId, withExtension: "json", subdirectory: "Content/Keys"),
              let data = try? Data(contentsOf: url),
              let key = try? JSONDecoder().decode(DecisionKey.self, from: data)
        else { return nil }
        return key
    }

    func step(_ id: String) -> KeyStep? {
        steps.first { $0.id == id }
    }
}

/// One couplet of the key: one question (`h`), what to know before
/// answering (`notes`, `orders`, `hint`), then its answers.
struct KeyStep: Decodable {
    let id: String
    /// The step's one question, shown beside its number and in the
    /// folded trail, e.g. "Prolonged unconjugated jaundice — which fits?"
    /// (F-2027-01-01-2: no separate name and question line).
    let h: String
    /// Facts the reader needs before answering — always shown.
    let notes: [KeyNote]
    /// How to choose when answers can overlap, e.g. "Take the first that fits."
    let hint: String?
    let options: [KeyOption]
    /// Tests and imaging to send at this step (F-2026-12-12-1): the base
    /// panel on the first step after "Is the child sick?", a conditional
    /// group on the step where its condition is chosen.
    let orders: [WorkupGroup]

    enum CodingKeys: String, CodingKey { case id, h, notes, hint, options, orders }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        h = try c.decode(String.self, forKey: .h)
        notes = try c.decodeIfPresent([KeyNote].self, forKey: .notes) ?? []
        hint = try c.decodeIfPresent(String.self, forKey: .hint)
        options = try c.decode([KeyOption].self, forKey: .options)
        orders = try c.decodeIfPresent([WorkupGroup].self, forKey: .orders) ?? []
    }
}

/// One answer: leads to another step (`next`), ends in an outcome
/// (`out`), or both — an outcome that is acted on and then read on
/// (e.g. "IV vitamin K, recheck INR" → "INR after vitamin K?").
struct KeyOption: Decodable {
    let label: String
    /// Picking this answer also sets the card's age (other blocks follow it).
    let age: AgeBand?
    let out: KeyOutcome?
    let next: String?

    enum CodingKeys: String, CodingKey { case label, age, out, next }
}

/// Where an answer lands. `kind` colors it like a pathway pill
/// (dc outpatient · step same day · floor admit · picu now); without
/// `kind` it is a neutral instruction.
struct KeyOutcome: Decodable {
    let kind: PillKind?
    let text: String
    let notes: [KeyNote]
    let linkCardId: String?
    let linkCalcId: String?
    let linkLabel: String?
    /// Tests to send once this outcome is reached (F-2026-12-12-1).
    let orders: [WorkupGroup]

    enum CodingKeys: String, CodingKey {
        case kind, text, notes, orders
        case linkCardId = "link_card_id", linkCalcId = "link_calc_id", linkLabel = "link_label"
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        kind = try c.decodeIfPresent(PillKind.self, forKey: .kind)
        text = try c.decode(String.self, forKey: .text)
        notes = try c.decodeIfPresent([KeyNote].self, forKey: .notes) ?? []
        linkCardId = try c.decodeIfPresent(String.self, forKey: .linkCardId)
        linkCalcId = try c.decodeIfPresent(String.self, forKey: .linkCalcId)
        linkLabel = try c.decodeIfPresent(String.self, forKey: .linkLabel)
        orders = try c.decodeIfPresent([WorkupGroup].self, forKey: .orders) ?? []
    }
}

/// What a key note is. `crit`/`warn`/`info` are tinted callouts;
/// `dontmiss` is a cause to exclude at this decision (the former
/// "Don't miss" list, F-2026-12-12-2); `pearl`/`pitfall` are the former
/// "Pearls & pitfalls" lines, placed where they change the decision
/// (F-2026-12-12-3).
enum KeyNoteKind: String, Decodable {
    case crit, warn, info, dontmiss, pearl, pitfall

    /// The callout tier; `nil` for the teaching kinds, drawn with a tile.
    var calloutTier: Tier? {
        switch self {
        case .crit: .crit
        case .warn, .dontmiss: .urg
        case .info: .ref
        case .pearl, .pitfall: nil
        }
    }

    /// The matching `pearls` kind, for the teaching notes.
    var pearlKind: PearlKind? {
        switch self {
        case .pearl: .pearl
        case .pitfall: .pitfall
        default: nil
        }
    }
}

/// A fact line inside a step or an outcome; with `k` it is set apart
/// as a tinted callout or a pearl / pitfall line.
struct KeyNote: Decodable {
    let text: String
    let k: KeyNoteKind?
    let linkCardId: String?
    let linkCalcId: String?
    let linkLabel: String?

    enum CodingKeys: String, CodingKey {
        case text, k
        case linkCardId = "link_card_id", linkCalcId = "link_calc_id", linkLabel = "link_label"
    }
}

extension DecisionKey {
    /// The orders met along an answered path — each step's, then its
    /// chosen outcome's — merged by group label in first-seen order, each
    /// item once within its group (F-2026-12-12-1 "Orders so far"). An item
    /// repeated under another label stays there too: the label is its
    /// condition.
    static func ordersAlong(_ trail: [(step: KeyStep, option: KeyOption)]) -> [WorkupGroup] {
        var merged: [(label: String, items: [String])] = []
        for group in trail.flatMap({ $0.step.orders + ($0.option.out?.orders ?? []) }) {
            let i = merged.firstIndex { $0.label == group.label } ?? {
                merged.append((group.label, []))
                return merged.count - 1
            }()
            merged[i].items += group.items.filter { !merged[i].items.contains($0) }
        }
        return merged.filter { !$0.items.isEmpty }.map { WorkupGroup(label: $0.label, items: $0.items) }
    }

    /// Every order group in the key, steps then outcomes, in file order.
    var allOrders: [WorkupGroup] {
        steps.flatMap { step in step.orders + step.options.flatMap { $0.out?.orders ?? [] } }
    }

    /// Every note in the key, steps then outcomes, in file order.
    var allNotes: [KeyNote] {
        steps.flatMap { step in step.notes + step.options.flatMap { $0.out?.notes ?? [] } }
    }

    /// Every `link_card_id` in the key, in file order, each once.
    var cardLinks: [String] {
        var seen = Set<String>()
        return allLinks.compactMap(\.card).filter { seen.insert($0).inserted }
    }

    /// Every `link_calc_id` in the key with its label, in file order.
    var calcRefs: [CalcRef] {
        allLinks.compactMap { link in link.calc.map { CalcRef(id: $0, label: link.label) } }
    }

    var calcLinks: [String] { calcRefs.map(\.id) }

    private var allLinks: [(card: String?, calc: String?, label: String?)] {
        func noteLinks(_ notes: [KeyNote]) -> [(card: String?, calc: String?, label: String?)] {
            notes.map { ($0.linkCardId, $0.linkCalcId, $0.linkLabel ?? $0.text) }
        }
        return steps.flatMap { step in
            noteLinks(step.notes) + step.options.flatMap { option -> [(card: String?, calc: String?, label: String?)] in
                guard let out = option.out else { return [] }
                return [(out.linkCardId, out.linkCalcId, out.linkLabel ?? option.label)] + noteLinks(out.notes)
            }
        }
    }

    /// Structural faults, empty when the key is sound: a missing start or
    /// `next` step, an answer with neither outcome nor next step, a step no
    /// path reaches, a loop, or a step with fewer than two answers.
    var faults: [String] {
        var found: [String] = []
        let ids = steps.map(\.id)
        if Set(ids).count != ids.count { found.append("\(id): duplicate step id") }
        if step(start) == nil { found.append("\(id): start '\(start)' is not a step") }
        for s in steps {
            if s.options.count < 2 { found.append("\(id)/\(s.id): fewer than two answers") }
            for o in s.options {
                if o.out == nil && o.next == nil { found.append("\(id)/\(s.id): answer '\(o.label)' is a dead end") }
                if let next = o.next, step(next) == nil { found.append("\(id)/\(s.id): next '\(next)' is not a step") }
                if let out = o.out, out.text.trimmingCharacters(in: .whitespaces).isEmpty {
                    found.append("\(id)/\(s.id): answer '\(o.label)' has an empty outcome")
                }
            }
            let orders = s.orders + s.options.flatMap { $0.out?.orders ?? [] }
            for group in orders where group.label.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                || group.items.isEmpty
                || group.items.contains(where: { $0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) {
                found.append("\(id)/\(s.id): order group '\(group.label)' without a label or items")
            }
        }
        // Age answers drive the card's age: only on the start step, one per age.
        for s in steps {
            let ages = s.options.compactMap(\.age)
            if !ages.isEmpty && s.id != start { found.append("\(id)/\(s.id): age answers off the start step") }
            if Set(ages).count != ages.count { found.append("\(id)/\(s.id): an age is offered twice") }
        }
        // Reachability and loops: depth-first from the start, each step
        // checked once (visiting = on the current path, done = finished).
        var visiting = Set<String>(), done = Set<String>()
        func walk(_ stepId: String) {
            if done.contains(stepId) { return }
            if visiting.contains(stepId) { found.append("\(id): loop through '\(stepId)'"); return }
            guard let s = step(stepId) else { return }
            visiting.insert(stepId)
            for next in s.options.compactMap(\.next) { walk(next) }
            visiting.remove(stepId)
            done.insert(stepId)
        }
        walk(start)
        for s in steps where !done.contains(s.id) { found.append("\(id): step '\(s.id)' is never reached") }
        return found
    }
}
