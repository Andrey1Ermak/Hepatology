import XCTest
@testable import HepReference

/// The release gate for bundled content. Every file under Content/ must
/// decode, and every reference between files must resolve — a broken link
/// fails the build instead of silently rendering a placeholder. Extend this
/// file (never weaken it) as new link types are added.
final class ContentIntegrityTests: XCTestCase {
    private let bundle = Bundle(for: ContentIntegrityTests.self)

    private func jsonFiles(_ folder: String) -> [URL] {
        guard let dir = bundle.url(forResource: folder, withExtension: nil, subdirectory: "Content"),
              let urls = try? FileManager.default.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)
        else { return [] }
        return urls.filter { $0.pathExtension == "json" }.sorted { $0.path < $1.path }
    }

    private func decode<T: Decodable>(_ type: T.Type, _ url: URL) throws -> T {
        do {
            return try JSONDecoder().decode(T.self, from: Data(contentsOf: url))
        } catch {
            XCTFail("\(url.lastPathComponent) failed to decode as \(T.self): \(error)")
            throw error
        }
    }

    private func allCards() throws -> [Card] {
        try jsonFiles("Cards").map { try decode(Card.self, $0) }
    }

    // MARK: Decoding

    func testEveryFileDecodesAndIdMatchesFilename() throws {
        for url in jsonFiles("Cards") {
            XCTAssertEqual(try decode(Card.self, url).id, url.deletingPathExtension().lastPathComponent)
        }
        for url in jsonFiles("Pathways") {
            XCTAssertEqual(try decode(Pathway.self, url).id, url.deletingPathExtension().lastPathComponent)
        }
        for url in jsonFiles("Calculators") {
            let screen = try decode(ChipScreen.self, url)
            XCTAssertEqual(screen.id, url.deletingPathExtension().lastPathComponent)
            _ = screen.verdictRule // traps on an unregistered named rule_id
        }
        for url in jsonFiles("ScoreCalcs") {
            XCTAssertEqual(try decode(ScoreCalcSchema.self, url).id, url.deletingPathExtension().lastPathComponent)
        }
    }

    /// A link's calc_id opens `NumericCalcSheet`, which renders a numeric
    /// calculator, a chip_screen or a score_calc — anything else shows
    /// "Calculator not available yet", a dead end.
    private func calculatorExists(_ id: String) -> Bool {
        NumericCalcRegistry.ids.contains(id)
            || ChipScreen.load(calcId: id, bundle: bundle) != nil
            || ScoreCalcSchema.load(calcId: id, bundle: bundle) != nil
    }

    /// Every score_calc is internally consistent: option ids unique within a
    /// dimension (selection is by id), bands ordered highest-min-first and
    /// covering the lowest reachable total (Leipzig can go to −1), and
    /// `max_score` equal to the real maximum.
    func testEveryScoreCalcIsConsistent() throws {
        for url in jsonFiles("ScoreCalcs") {
            let schema = try decode(ScoreCalcSchema.self, url)
            var lowest = 0, highest = 0
            for dim in schema.dimensions {
                let sets = dim.options.map { [$0] } ?? (dim.conditionalOptions ?? []).map(\.options)
                XCTAssertFalse(sets.isEmpty, "\(schema.id).\(dim.key): no options")
                for options in sets {
                    XCTAssertFalse(options.isEmpty, "\(schema.id).\(dim.key): empty option set")
                    XCTAssertEqual(Set(options.map(\.value)).count, options.count,
                                   "\(schema.id).\(dim.key): duplicate option value — two chips would light up together")
                }
                guard dim.scored else { continue }
                for option in sets.joined() {
                    XCTAssertTrue(option.points != nil || Int(option.value) != nil,
                                  "\(schema.id).\(dim.key).\(option.value): no points — would silently score 0")
                }
                // Exact while the gating dimension is unscored (ADS: age);
                // a scored gate would need per-combination maxima.
                let scores = sets.flatMap { $0.map(\.score) }
                lowest += sets.map { $0.map(\.score).min() ?? 0 }.min() ?? 0
                highest += scores.max() ?? 0
            }
            XCTAssertEqual(schema.maxScore, highest, "\(schema.id): max_score is not the real maximum")
            let mins = schema.bands.map(\.min)
            XCTAssertEqual(mins, mins.sorted(by: >), "\(schema.id): bands must be ordered highest-min-first")
            XCTAssertEqual(Set(mins).count, mins.count, "\(schema.id): two bands share a min")
            XCTAssertLessThanOrEqual(mins.last ?? .max, lowest, "\(schema.id): the lowest total (\(lowest)) gets no band")
        }
    }

    // MARK: Manifest

    func testManifestAndCardFilesMatchOneToOne() throws {
        let entries = try manifestEntries()
        let manifestIDs = entries.map(\.id)
        XCTAssertEqual(Set(manifestIDs).count, manifestIDs.count, "duplicate id in manifest.json")

        let cards = Dictionary(uniqueKeysWithValues: try allCards().map { ($0.id, $0) })
        XCTAssertEqual(Set(manifestIDs), Set(cards.keys), "manifest.json and Content/Cards must list the same ids")
        for entry in entries {
            XCTAssertEqual(cards[entry.id]?.cat, entry.cat, "\(entry.id): manifest cat differs from card cat")
        }
    }

    // MARK: Card metadata (§5.1)

    /// §3.3/§12.3: on an algorithm card each anatomy section carries its
    /// exact title on the right block type, so it gets its I–IX numeral — a
    /// typo such as "Red Flags " or "Dont miss" would silently drop it.
    func testAlgorithmCardAnatomyHeadingsAreSectionTitles() throws {
        // heading → block types allowed to carry it
        let expected: [String: Set<String>] = [
            "Red flags": ["note"], "Age": ["age_switch"], "Algorithm": ["pathway", "key"],
            "First contact": ["workup"], "Don't miss": ["list"], "Why": ["text"],
            "Pearls & pitfalls": ["pearls"], "Guidelines": ["guideline_compare"], "Test yourself": ["case"],
        ]
        let required = ["Red flags", "First contact", "Don't miss", "Why", "Pearls & pitfalls", "Guidelines", "Test yourself"]
        for card in try allCards() where card.cat != .ref {
            var found: Set<String> = []
            for block in card.blocks {
                let typed: (type: String, h: String?)
                switch block {
                case .note(let b): typed = ("note", b.h)
                case .list(let b): typed = ("list", b.h)
                case .text(let b): typed = ("text", b.h)
                case .pathway(let b): typed = ("pathway", b.h)
                case .ageSwitch(let b): typed = ("age_switch", b.h)
                case .key(let b): typed = ("key", b.h)
                case .workup(let b): typed = ("workup", b.h)
                case .pearls(let b): typed = ("pearls", b.h)
                case .guidelineCompare(let b): typed = ("guideline_compare", b.h)
                case .cases(let b): typed = ("case", b.h)
                default: continue
                }
                guard let h = typed.h else { continue }
                if let title = CardAnatomy.sections.first(where: { $0.caseInsensitiveCompare(h.trimmingCharacters(in: .whitespaces)) == .orderedSame }) {
                    XCTAssertEqual(h, title, "\(card.id): heading \"\(h)\" should read exactly \"\(title)\"")
                    XCTAssertTrue(expected[title]?.contains(typed.type) ?? false,
                                  "\(card.id): \"\(title)\" on a \(typed.type) block")
                    found.insert(title)
                }
            }
            // A key carries the red flags (D-2026-12-12-1, D-2026-12-25-1).
            let keyCarriesRedFlags = !card.keyIds.isEmpty
            // Folded into the key (F-2026-12-12-1…3): its orders stand for
            // First contact, its dontmiss notes for Don't miss, its pearl and
            // pitfall notes for Pearls; FoldedSectionsTests holds what they
            // carried before.
            let keys = FoldedSectionsFixture.keyCarriedCardIds.contains(card.id)
                ? card.keyIds.compactMap { DecisionKey.load(keyId: $0, bundle: bundle) } : []
            let notes = keys.flatMap(\.allNotes)
            var carriedByKey: Set<String> = []
            if keys.contains(where: { !$0.allOrders.isEmpty }) { carriedByKey.insert("First contact") }
            if notes.contains(where: { $0.k == .dontmiss }) { carriedByKey.insert("Don't miss") }
            if notes.contains(where: { $0.k == .pearl || $0.k == .pitfall }) { carriedByKey.insert("Pearls & pitfalls") }
            for title in required where !found.contains(title) {
                if title == "Red flags", keyCarriesRedFlags { continue }
                if carriedByKey.contains(title) { continue }
                XCTFail("\(card.id): no \"\(title)\" section (§3.3)")
            }
            XCTAssertFalse(found.isDisjoint(with: ["Age", "Algorithm"]), "\(card.id): neither Age nor Algorithm section")
        }
    }

    /// F-2026-12-04-6: on every algorithm card the sections actually shown
    /// read I, II, III… in display order — no gap for a missing or hidden
    /// section, no section shown twice, no anatomy heading left unnumbered.
    func testEveryCardNumbersItsShownSectionsWithoutGaps() throws {
        for card in try allCards() where card.cat != .ref {
            let numbering = AnatomyNumbering(card: card)
            let shown = card.shownBlocks.map(\.displayHeading)
                .compactMap { CardAnatomy.section(named: $0) }
            XCTAssertEqual(Set(shown).count, shown.count, "\(card.id): a section is shown twice")
            XCTAssertFalse(shown.isEmpty, "\(card.id): no anatomy section")
            // F-2027-01-01-1: a lone section (the key) is neither numbered
            // nor headed.
            if shown.count == 1 {
                XCTAssertTrue(numbering.numerals.isEmpty, "\(card.id): its only section is numbered")
                XCTAssertEqual(numbering.soleSection, shown.first, "\(card.id): lone section not recognized")
                XCTAssertTrue(numbering.hidesHeading(shown.first), "\(card.id): lone section still headed")
                continue
            }
            XCTAssertNil(numbering.soleSection, "\(card.id): several sections, yet one is treated as alone")
            let numerals = shown.map { numbering.numeral(for: $0) }
            let expected = (0..<shown.count).map { RomanNumeral.string($0 + 1) }
            XCTAssertEqual(numerals, expected, "\(card.id): section numbers are not I, II, III… without gaps")
            // Independent of the numbering code: shown sections follow the
            // §3.3 order, so numeral I always lands on the first section.
            let order = shown.compactMap { CardAnatomy.sections.firstIndex(of: $0) }
            XCTAssertEqual(order, order.sorted(), "\(card.id): sections out of §3.3 order")
            XCTAssertEqual(numbering.numerals.count, shown.count, "\(card.id): a numbered section is not shown")
        }
        // Reference cards are never numbered.
        for card in try allCards() where card.cat == .ref {
            XCTAssertTrue(AnatomyNumbering(card: card).numerals.isEmpty, "\(card.id): reference card numbered")
        }
    }

    /// Legacy `done`/`reviewed` booleans were replaced by `status`; a card
    /// still carrying them would decode silently and lose its badge.
    func testNoCardUsesLegacyStatusKeys() throws {
        for url in jsonFiles("Cards") {
            let object = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any])
            for key in ["done", "reviewed"] {
                XCTAssertNil(object[key], "\(url.lastPathComponent): legacy key '\(key)' — use \"status\"")
            }
        }
    }

    func testCardMetadataIsWellFormed() throws {
        let cards = try allCards()
        let ids = Set(cards.map(\.id))
        for card in cards {
            if let related = card.related {
                XCTAssertEqual(Set(related).count, related.count, "\(card.id): duplicate related id")
            }
            if let plan = card.plan {
                XCTAssertEqual(Set(plan.map(\.block)).count, plan.count, "\(card.id): plan block listed twice")
            }
            for id in card.related ?? [] {
                XCTAssertTrue(ids.contains(id), "\(card.id): related card '\(id)' missing")
                XCTAssertNotEqual(id, card.id, "\(card.id): lists itself as related")
            }
            for ref in card.plan ?? [] {
                XCTAssertTrue((1...26).contains(ref.block), "\(card.id): plan block \(ref.block) outside 1–26")
                XCTAssertEqual(Set(ref.days).count, ref.days.count, "\(card.id): duplicate day in plan block \(ref.block)")
                XCTAssertFalse(ref.days.isEmpty, "\(card.id): plan block \(ref.block) lists no days")
                for day in ref.days {
                    XCTAssertTrue((1...14).contains(day), "\(card.id): plan day \(day) outside 1–14")
                }
            }
            if let ages = card.ages {
                XCTAssertFalse(ages.isEmpty, "\(card.id): empty ages — omit the field instead")
            }
        }
    }

    // MARK: Registries (§5.5)

    private func registry<T: Decodable>(_ name: String, as type: T.Type) throws -> T {
        let url = try XCTUnwrap(
            bundle.url(forResource: name, withExtension: "json", subdirectory: "Content/Registry"),
            "Content/Registry/\(name).json missing"
        )
        return try decode(T.self, url)
    }

    func testEveryRegistryDecodes() throws {
        _ = try registry("guidelines", as: [Guideline].self)
        _ = try registry("labs", as: [LabTest].self)
        _ = try registry("plan", as: [PlanBlock].self)
        _ = try registry("cases", as: [ClinicalCase].self)
        _ = try registry("synonyms", as: [String: [String]].self)
    }

    /// Every synonym's canonical term must find a card (otherwise its aliases
    /// lead nowhere), every card must be findable through at least one
    /// canonical term, and no alias may be blank or repeat its own term.
    func testSynonymsReachEveryCard() throws {
        let synonyms = try registry("synonyms", as: [String: [String]].self)
        let cards = try allCards()
        for (canonical, aliases) in synonyms.sorted(by: { $0.key < $1.key }) {
            let term = SearchMatcher.normalize(canonical)
            XCTAssertTrue(cards.contains { SearchMatcher.card($0, contains: term) },
                          "synonym '\(canonical)' matches no card title, code or tag")
            XCTAssertFalse(aliases.isEmpty, "synonym '\(canonical)' has no aliases")
            let normalized = aliases.map(SearchMatcher.normalize)
            XCTAssertFalse(normalized.contains(""), "synonym '\(canonical)' has a blank alias")
            XCTAssertFalse(normalized.contains(term), "synonym '\(canonical)' lists itself as an alias")
            XCTAssertEqual(Set(normalized).count, normalized.count, "synonym '\(canonical)' repeats an alias")
        }
        let terms = synonyms.keys.map(SearchMatcher.normalize)
        for card in cards where !terms.contains(where: { SearchMatcher.card(card, contains: $0) }) {
            XCTFail("card '\(card.id)' is not reachable from any synonym term")
        }
    }

    /// 26 blocks × 14 days, each block starting the day after the previous one ends.
    func testPlanCoversTheYearWithoutGaps() throws {
        let plan = try registry("plan", as: [PlanBlock].self)
        XCTAssertEqual(plan.map(\.block), Array(1...26))
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = try XCTUnwrap(TimeZone(identifier: "UTC"))
        let formatter = DateFormatter()
        formatter.calendar = calendar
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "UTC")
        formatter.dateFormat = "yyyy-MM-dd"
        var expectedStart: Date?
        for block in plan {
            XCTAssertEqual(block.days.map(\.day), Array(1...14), "block \(block.block): days must be 1–14")
            XCTAssertFalse(block.title.isEmpty, "block \(block.block): empty title")
            for day in block.days {
                XCTAssertFalse(day.topic.isEmpty, "block \(block.block) day \(day.day): empty topic")
            }
            let start = try XCTUnwrap(formatter.date(from: block.start), "block \(block.block): bad start '\(block.start)'")
            if let expectedStart {
                XCTAssertEqual(start, expectedStart, "block \(block.block): starts \(block.start), expected the day after block \(block.block - 1)")
            }
            expectedStart = calendar.date(byAdding: .day, value: 14, to: start)
        }
    }

    /// plan.json `cards` and each card's own `plan` describe the same links,
    /// so the Study tab and a card's Links section never disagree.
    func testPlanCardsMatchCardPlans() throws {
        let plan = try registry("plan", as: [PlanBlock].self)
        var fromPlan: [String: Set<String>] = [:]
        for block in plan {
            for day in block.days {
                fromPlan["\(block.block)-\(day.day)"] = Set(day.cards)
            }
        }
        var fromCards: [String: Set<String>] = [:]
        for card in try allCards() {
            for ref in card.plan ?? [] {
                for day in ref.days {
                    fromCards["\(ref.block)-\(day)", default: []].insert(card.id)
                }
            }
        }
        for key in Set(fromPlan.keys).union(fromCards.keys) {
            let listed = fromPlan[key] ?? []
            let cited = fromCards[key] ?? []
            XCTAssertEqual(listed.subtracting(cited), [], "plan \(key): listed in plan.json, but the card's own plan omits this day")
            XCTAssertEqual(cited.subtracting(listed), [], "plan \(key): the card cites this day, but plan.json does not list it")
        }
    }

    /// A lesson stamp is a real calendar date (set by tools/sync_sources.py).
    func testPlanLessonStamps() throws {
        let plan = try registry("plan", as: [PlanBlock].self)
        for block in plan {
            for day in block.days {
                if let lesson = day.lesson {
                    XCTAssertNotNil(lesson.range(of: #"^\d{4}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01])$"#, options: .regularExpression),
                                    "plan \(block.block)-\(day.day): lesson '\(lesson)' must be YYYY-MM-DD")
                }
            }
        }
    }

    /// D-2026-12-03-1: collapsed, the header names at most
    /// `CardHeaderView.sourceLimit` sources, and the long lists really collapse.
    func testHeaderSourceLineCollapsesOnRealContent() throws {
        let guidelines = try registry("guidelines", as: [Guideline].self)
        for card in try allCards() {
            guard let s = card.sourceSummary(in: guidelines, limit: CardHeaderView.sourceLimit), s.hidden > 0 else { continue }
            XCTAssertEqual(s.shown.components(separatedBy: " · ").count, CardHeaderView.sourceLimit, "\(card.id): collapsed header source count")
        }
        let genetics = try XCTUnwrap(try allCards().first { $0.id == "ref_genetics" })
        XCTAssertGreaterThan(try XCTUnwrap(genetics.sourceSummary(in: guidelines, limit: CardHeaderView.sourceLimit)).hidden, 0,
                             "ref_genetics cites 10+ sources and must collapse")
    }

    func testRegistryLinksResolve() throws {
        let cardIDs = Set(try allCards().map(\.id))
        let guidelines = try registry("guidelines", as: [Guideline].self)
        let guidelineIDs = Set(guidelines.map(\.id))
        XCTAssertEqual(guidelineIDs.count, guidelines.count, "duplicate id in guidelines.json")
        for g in guidelines {
            if let old = g.supersedes {
                XCTAssertTrue(guidelineIDs.contains(old), "\(g.id): supersedes unknown '\(old)'")
            }
            XCTAssertNotNil(g.checked.range(of: #"^\d{4}-(0[1-9]|1[0-2])$"#, options: .regularExpression), "\(g.id): checked must be YYYY-MM")
        }

        let labs = try registry("labs", as: [LabTest].self)
        XCTAssertEqual(Set(labs.map(\.id)).count, labs.count, "duplicate id in labs.json")
        for lab in labs {
            for band in lab.bands {
                XCTAssertTrue(guidelineIDs.contains(band.source), "\(lab.id): source '\(band.source)' not in guidelines.json")
                XCTAssertTrue(band.low != nil || band.high != nil, "\(lab.id) \(band.age): band without a limit")
                if let low = band.low, let high = band.high {
                    XCTAssertLessThanOrEqual(low, high, "\(lab.id) \(band.age): low above high")
                }
            }
        }

        let cases = try registry("cases", as: [ClinicalCase].self)
        XCTAssertEqual(Set(cases.map(\.id)).count, cases.count, "duplicate id in cases.json")
        for c in cases {
            XCTAssertTrue(cardIDs.contains(c.card), "\(c.id): card '\(c.card)' missing")
        }

        let plan = try registry("plan", as: [PlanBlock].self)
        for block in plan {
            for day in block.days {
                for id in day.cards {
                    XCTAssertTrue(cardIDs.contains(id), "plan \(block.block)-\(day.day): card '\(id)' missing")
                }
            }
        }

        for card in try allCards() {
            for id in card.guidelines ?? [] {
                XCTAssertTrue(guidelineIDs.contains(id), "\(card.id): guideline '\(id)' not in guidelines.json")
            }
            for ref in card.plan ?? [] {
                let days = Set(plan.first { $0.block == ref.block }?.days.map(\.day) ?? [])
                for day in ref.days {
                    XCTAssertTrue(days.contains(day), "\(card.id): plan \(ref.block)-\(day) not in plan.json")
                }
            }
        }
    }

    // MARK: Links

    func testEveryBlockReferenceResolves() throws {
        for card in try allCards() {
            for block in card.blocks {
                switch block {
                case .pathway(let b):
                    XCTAssertNotNil(Pathway.load(pathId: b.pathId, bundle: bundle), "\(card.id): pathway '\(b.pathId)' missing")
                case .chipScreen(let b):
                    XCTAssertNotNil(ChipScreen.load(calcId: b.calcId, bundle: bundle), "\(card.id): chip_screen '\(b.calcId)' missing")
                case .scoreCalc(let b):
                    XCTAssertNotNil(ScoreCalcSchema.load(calcId: b.calcId, bundle: bundle), "\(card.id): score_calc '\(b.calcId)' missing")
                case .numericCalc(let b):
                    XCTAssertTrue(NumericCalcRegistry.ids.contains(b.calcId), "\(card.id): numeric_calc '\(b.calcId)' not in NumericCalcRegistry")
                case .ageSwitch(let b):
                    for option in b.options {
                        XCTAssertNotNil(Pathway.load(pathId: option.pathId, bundle: bundle), "\(card.id): age_switch '\(option.age.rawValue)' pathway '\(option.pathId)' missing")
                    }
                case .key(let b):
                    XCTAssertNotNil(DecisionKey.load(keyId: b.keyId, bundle: bundle), "\(card.id): key '\(b.keyId)' missing")
                default:
                    break
                }
            }
        }
    }

    func testEveryPathwayCalculatorLinkResolves() throws {
        for url in jsonFiles("Pathways") {
            let pathway = try decode(Pathway.self, url)
            for id in pathway.calcLinks {
                XCTAssertTrue(
                    calculatorExists(id),
                    "\(pathway.id): link_calc_id '\(id)' resolves to no calculator"
                )
            }
        }
    }

    /// A `link_card_id` must open a bundled card listed in the manifest —
    /// a link to a card that isn't written yet is added on the day the
    /// target card ships (§4.5), never ahead of it. A pathway must not link
    /// back to the card that shows it: that button would go nowhere new.
    func testEveryPathwayCardLinkResolves() throws {
        let cards = try allCards()
        // Manifest ↔ Cards is already one-to-one (testManifestAndCardFilesMatchOneToOne).
        let cardIDs = Set(cards.map(\.id))
        var ownersByPathway: [String: Set<String>] = [:]
        for card in cards {
            for id in card.pathIds {
                ownersByPathway[id, default: []].insert(card.id)
            }
        }
        for url in jsonFiles("Pathways") {
            let pathway = try decode(Pathway.self, url)
            for id in pathway.cardLinks {
                XCTAssertTrue(cardIDs.contains(id), "\(pathway.id): link_card_id '\(id)' resolves to no bundled card")
                XCTAssertFalse(ownersByPathway[pathway.id, default: []].contains(id), "\(pathway.id): link_card_id '\(id)' points back to its own card")
            }
        }
    }

    /// Every chip_screen has a human-readable `title`, so a link without
    /// `link_label` never shows the raw id ("C_VITK_INR") as the sheet's
    /// header (BACKLOG «inr_prolonged — доработки», п. 3).
    func testEveryChipScreenHasATitle() throws {
        let files = jsonFiles("Calculators")
        XCTAssertFalse(files.isEmpty, "no chip_screen calculators bundled")
        for url in files {
            let screen = try decode(ChipScreen.self, url)
            let title = screen.title?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            XCTAssertFalse(title.isEmpty, "\(screen.id): chip_screen without a title")
            XCTAssertNotEqual(title, screen.id, "\(screen.id): title is the raw id")
        }
    }

    // MARK: Dichotomous keys (F-2026-12-04-7)

    /// Every key decodes and is sound: start and every `next` resolve,
    /// every answer ends in an outcome or leads on, every step is reached,
    /// no loops, at least two answers per step. Every key is shown by a
    /// card, and only by one.
    func testEveryDecisionKeyIsSoundAndOwned() throws {
        let owners = try allCards().flatMap { card in card.keyIds.map { ($0, card.id) } }
        let files = jsonFiles("Keys")
        XCTAssertFalse(files.isEmpty, "no keys bundled")
        for url in files {
            let key = try decode(DecisionKey.self, url)
            XCTAssertEqual(key.faults, [], "\(key.id): unsound key")
            XCTAssertEqual(owners.filter { $0.0 == key.id }.count, 1, "\(key.id): shown by \(owners.filter { $0.0 == key.id }.count) cards, expected 1")
            XCTAssertEqual(url.deletingPathExtension().lastPathComponent, key.id, "\(url.lastPathComponent): id differs from file name")
        }
    }

    /// F-2027-01-01-2: a step is one question beside its number — `h` is
    /// that question, ends in "?", is not blank, and no step keeps the old
    /// separate `q` line (the app no longer shows it, so its words would
    /// silently vanish).
    func testEveryKeyStepIsOneQuestion() throws {
        for url in jsonFiles("Keys") {
            let raw = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any])
            let steps = try XCTUnwrap(raw["steps"] as? [[String: Any]], url.lastPathComponent)
            for step in steps {
                let id = step["id"] as? String ?? "?"
                XCTAssertNil(step["q"], "\(url.lastPathComponent) · \(id): separate \"q\" line — fold it into \"h\"")
                let h = (step["h"] as? String ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
                XCTAssertTrue(h.hasSuffix("?"), "\(url.lastPathComponent) · \(id): \"\(h)\" is not a question")
            }
        }
    }

    /// Key links open a bundled card (never the key's own card) or a real
    /// calculator; an `age` answer names an age the card covers.
    func testEveryDecisionKeyLinkResolves() throws {
        let cards = try allCards()
        let cardIDs = Set(cards.map(\.id))
        for card in cards {
            for keyId in card.keyIds {
                let key = try XCTUnwrap(DecisionKey.load(keyId: keyId, bundle: bundle), keyId)
                for id in key.cardLinks {
                    XCTAssertTrue(cardIDs.contains(id), "\(keyId): link_card_id '\(id)' resolves to no bundled card")
                    XCTAssertNotEqual(id, card.id, "\(keyId): link_card_id points back to its own card")
                }
                for id in key.calcLinks {
                    XCTAssertTrue(calculatorExists(id),
                                  "\(keyId): link_calc_id '\(id)' resolves to no calculator")
                }
                for age in key.steps.flatMap(\.options).compactMap(\.age) {
                    XCTAssertTrue((card.ages ?? []).contains(age), "\(keyId): age '\(age.rawValue)' not in card ages")
                }
            }
        }
    }

    /// F-2026-12-06-1 / D-2026-12-12-1: every algorithm card is built on a
    /// dichotomous key (the old pathway rollback was removed, D-2026-12-25-1).
    func testEveryAlgorithmCardHasAKey() throws {
        for card in try allCards() where card.cat != .ref {
            XCTAssertFalse(card.keyIds.isEmpty, "\(card.id): algorithm card without a key (§3.3, §5.3)")
        }
    }

    /// F-2026-12-04-5 / D-2026-12-12-1: with the red-flags block gone from
    /// the screen, "red flags first" (§3.2) is the key's job. On a card with
    /// a key, the key is the first block shown, and its first question is
    /// "Is the … sick?" — straight away, or right after the age question for
    /// every age answer that goes on. That the red-flag lines themselves
    /// survive in the key is a clinical check, done line by line in the
    /// reconciliation reports (reports/2026-12-0[5-9]…, 2026-12-1[0-2]).
    func testKeyedCardOpensOnTheKeyAndItsSickStep() throws {
        func isSickStep(_ step: KeyStep?) -> Bool {
            guard let h = step?.h else { return false }
            return h.hasPrefix("Is the ") && (h.hasSuffix(" sick?") || h.contains(" sick or "))
        }
        for card in try allCards() where !card.keyIds.isEmpty {
            guard case .key = card.shownBlocks.first else {
                XCTFail("\(card.id): the key is not the first block shown"); continue
            }
            XCTAssertFalse(card.blocks.contains(where: \.isRedFlags), "\(card.id): red flags beside the key")
            for keyId in card.keyIds {
                let key = try XCTUnwrap(DecisionKey.load(keyId: keyId, bundle: bundle), keyId)
                let steps = Dictionary(key.steps.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
                let start = steps[key.start]
                if isSickStep(start) { continue }
                let ageAnswers = start?.options.filter { $0.age != nil } ?? []
                XCTAssertFalse(ageAnswers.isEmpty, "\(keyId): first step is neither \"Is the … sick?\" nor the age question")
                for option in ageAnswers where option.next != nil {
                    XCTAssertTrue(isSickStep(option.next.flatMap { steps[$0] }),
                                  "\(keyId): age answer \"\(option.label)\" does not go on to \"Is the … sick?\"")
                }
            }
        }
    }

    /// F-2026-12-04-7 "nothing is lost": the cards and calculators each old
    /// pathway handed off to, recorded on 2026-12-25 just before the frozen
    /// pathways were deleted (D-2026-12-25-1; they matched the keys exactly).
    /// Each key must still reach every one of them; a key may grow new links.
    static let removedPathwayLinks: [String: (cards: [String], calcs: [String])] = [
        "alp_isolated": (cards: ["alt_elevated", "chol_0_3m", "ggt_isolated"], calcs: ["c_uln", "c_vitamins"]),
        "alt_elevated": (cards: ["aatd", "alp_isolated", "ast_isolated", "ggt_isolated", "inr_prolonged", "ref_norms"], calcs: ["c_conj_bili", "c_rratio", "c_uln", "nac"]),
        "ast_isolated": (cards: ["alt_elevated"], calcs: ["c_uln"]),
        "chol_0_3m": (cards: ["chol_low_ggt", "chol_preterm_pn", "inr_prolonged", "kasai_fever", "neo_jaundice", "ref_biopsy", "ref_genetics", "ref_imaging", "ref_metabolic"], calcs: ["c_conj_bili", "c_kasai_clock", "c_vitamins"]),
        "chol_preterm_pn": (cards: ["chol_0_3m", "inr_prolonged", "ref_imaging"], calcs: ["c_conj_bili", "c_vitamins"]),
        "ggt_isolated": (cards: ["alt_elevated"], calcs: ["c_uln"]),
        "inr_prolonged": (cards: ["chol_0_3m"], calcs: ["c_vitk_inr"]),
        "kasai_fever": (cards: ["chol_0_3m", "inr_prolonged", "ref_imaging"], calcs: []),
        "neo_jaundice": (cards: ["chol_0_3m", "chol_preterm_pn", "inr_prolonged", "unconj_bili"], calcs: ["c_conj_bili"]),
        "unconj_bili": (cards: ["alt_elevated", "chol_0_3m", "chol_3_12m", "neo_jaundice", "ref_norms"], calcs: ["c_conj_bili"]),
    ]

    func testDecisionKeyKeepsEveryRemovedPathwayLink() throws {
        let cards = Dictionary(uniqueKeysWithValues: try allCards().map { ($0.id, $0) })
        for (id, old) in Self.removedPathwayLinks {
            let card = try XCTUnwrap(cards[id], id)
            let keys = card.keyIds.compactMap { DecisionKey.load(keyId: $0, bundle: bundle) }
            XCTAssertFalse(keys.isEmpty, "\(id): no key")
            let cardLinks = Set(keys.flatMap(\.cardLinks)), calcLinks = Set(keys.flatMap(\.calcLinks))
            for target in old.cards {
                XCTAssertTrue(cardLinks.contains(target), "\(id): key lost the link to card '\(target)' the old pathway had")
            }
            for calc in old.calcs {
                XCTAssertTrue(calcLinks.contains(calc), "\(id): key lost the link to calculator '\(calc)' the old pathway had")
            }
        }
    }

    /// An age switch offers a real choice: at least two branches, one chip
    /// per age, each age one the card says it covers, each branch its own
    /// pathway.
    func testEveryAgeSwitchIsAWellFormedChoice() throws {
        for card in try allCards() {
            for block in card.blocks {
                guard case .ageSwitch(let b) = block else { continue }
                let ages = b.options.map(\.age)
                XCTAssertGreaterThanOrEqual(b.options.count, 2, "\(card.id): age_switch needs at least two options")
                XCTAssertEqual(Set(ages).count, ages.count, "\(card.id): age_switch repeats an age")
                XCTAssertEqual(Set(b.options.map(\.pathId)).count, b.options.count, "\(card.id): age_switch repeats a path_id")
                for option in b.options {
                    XCTAssertFalse(option.label.trimmingCharacters(in: .whitespaces).isEmpty, "\(card.id): age_switch '\(option.age.rawValue)' has no label")
                }
                XCTAssertNotNil(card.ages, "\(card.id): age_switch requires card ages")
                for age in ages {
                    XCTAssertTrue((card.ages ?? []).contains(age), "\(card.id): age_switch age '\(age.rawValue)' not in card ages")
                }
            }
        }
    }

    /// A workup block is a list of orders to copy: every group is labeled
    /// and holds at least one non-empty item.
    func testEveryWorkupIsWellFormed() throws {
        for card in try allCards() {
            for block in card.blocks {
                guard case .workup(let b) = block else { continue }
                XCTAssertFalse(b.groups.isEmpty, "\(card.id): workup has no groups")
                for group in b.groups {
                    XCTAssertFalse(group.label.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(card.id): workup group without a label")
                    XCTAssertFalse(group.items.isEmpty, "\(card.id): workup group '\(group.label)' has no items")
                    for item in group.items {
                        XCTAssertFalse(item.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(card.id): workup group '\(group.label)' has an empty item")
                    }
                }
            }
        }
    }

    /// A lab_norms block shows registry limits: it names at least one
    /// analyte, none twice, and every one exists in labs.json with at least
    /// one band (each band's source is checked in testRegistryLinksResolve).
    func testEveryLabNormsAnalyteExists() throws {
        let labs = try registry("labs", as: [LabTest].self)
        let byID = Dictionary(labs.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        for card in try allCards() {
            for block in card.blocks {
                guard case .labNorms(let b) = block else { continue }
                XCTAssertFalse(b.analytes.isEmpty, "\(card.id): lab_norms lists no analytes")
                XCTAssertEqual(Set(b.analytes).count, b.analytes.count, "\(card.id): lab_norms repeats an analyte")
                for id in b.analytes {
                    XCTAssertNotNil(byID[id], "\(card.id): lab_norms analyte '\(id)' not in labs.json")
                    XCTAssertFalse(byID[id]?.bands.isEmpty ?? false, "\(card.id): lab_norms analyte '\(id)' has no bands")
                }
            }
        }
    }

    /// On a card with an age switch, LabNormsBlockView highlights the rows of
    /// the chosen age through each band's `AgeBand`. A finer band that
    /// straddles an `AgeBand` boundary (CALIPER "15 d–11 mo" holds days of
    /// `neo`) would light up for the wrong age, so every band shown there
    /// must lie wholly inside the `AgeBand` it names (D-2026-11-28-2).
    func testLabNormsOnAgeSwitchCardsStayInsideTheirAgeBand() throws {
        let labs = try registry("labs", as: [LabTest].self)
        let byID = Dictionary(labs.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        for card in try allCards() {
            let hasAgeSwitch = card.blocks.contains {
                if case .ageSwitch = $0 { return true } else { return false }
            }
            guard hasAgeSwitch else { continue }
            for block in card.blocks {
                guard case .labNorms(let b) = block else { continue }
                for id in b.analytes {
                    for band in byID[id]?.bands ?? [] {
                        let problem = Self.ageBoundaryProblem(band)
                        XCTAssertNil(problem, "\(card.id) · \(id): \(problem ?? "")")
                    }
                }
            }
        }
    }

    /// The guard above is not vacuous: it flags straddling labels such as
    /// the CALIPER ones and a mis-assigned `within`, and passes whole and
    /// contained ones. It also flags a real straddling band in labs.json, so
    /// the parser stays tied to the bundled label format.
    func testAgeBoundaryCheckFlagsStraddlingBands() throws {
        let alp = try XCTUnwrap(try registry("labs", as: [LabTest].self).first { $0.id == "alp" })
        let infancy = try XCTUnwrap(alp.bands.first { $0.age == "15 d\u{2013}11 mo" })
        XCTAssertNotNil(Self.ageBoundaryProblem(infancy), "CALIPER 15 d–11 mo starts inside neo")

        func band(_ age: String, _ within: AgeBand?) -> LabBand {
            LabBand(age: age, within: within, sex: nil, low: nil, high: 1, source: "x")
        }
        XCTAssertNotNil(Self.ageBoundaryProblem(band("15 d–11 mo", .infant)))
        XCTAssertNotNil(Self.ageBoundaryProblem(band("7–11 y", .child)))
        XCTAssertNotNil(Self.ageBoundaryProblem(band("10–12 y", .teen)))
        XCTAssertNotNil(Self.ageBoundaryProblem(band("1–2 y", .infant)))
        XCTAssertNotNil(Self.ageBoundaryProblem(band("about 2 weeks", .neo)), "unreadable label must fail")
        XCTAssertNil(Self.ageBoundaryProblem(band("child", nil)))
        XCTAssertNil(Self.ageBoundaryProblem(band("Day 3", .neo)))
        XCTAssertNil(Self.ageBoundaryProblem(band("0–14 d", .neo)))
        XCTAssertNil(Self.ageBoundaryProblem(band("22–28 d", .neo)))
        XCTAssertNil(Self.ageBoundaryProblem(band("29–45 d", .infant)))
        XCTAssertNil(Self.ageBoundaryProblem(band("6–12 mo", .infant)))
        XCTAssertNil(Self.ageBoundaryProblem(band("1–10 y", .child)))
        XCTAssertNil(Self.ageBoundaryProblem(band("12–18 y", .teen)))
    }

    /// Age in days, half-open: neo 0–28 d, infant 29 d to the 1st birthday,
    /// child 1–10 y, teen 11–18 y (CLAUDE.md §5.1).
    private static func dayRange(of age: AgeBand) -> Range<Double> {
        switch age {
        case .neo: 0..<29
        case .infant: 29..<365
        case .child: 365..<(11 * 365)
        case .teen: (11 * 365)..<(19 * 365)
        }
    }

    /// Reads a finer label as a half-open range of days. "A–B y" runs to the
    /// (B+1)th birthday, "A–B d" through day B, "A–B mo" through month B
    /// except that "12 mo" means the first birthday; "Day N" is one day.
    /// Nil when the label is not one of these forms.
    private static func dayRange(of label: String) -> Range<Double>? {
        let text = label.replacingOccurrences(of: "\u{2013}", with: "-")
        let unit: [String: Double] = ["d": 1, "mo": 365.0 / 12, "y": 365]
        func end(_ value: Double, _ u: String) -> Double {
            u == "mo" && value == 12 ? 365 : (value + 1) * unit[u]!
        }
        if let m = text.wholeMatch(of: #/Day (\d+)/#), let n = Double(m.1) {
            return n..<(n + 1)
        }
        if let m = text.wholeMatch(of: #/(\d+)-(\d+) (d|mo|y)/#),
           let a = Double(m.1), let b = Double(m.2), let u = unit[String(m.3)], a <= b {
            return (a * u)..<end(b, String(m.3))
        }
        if let m = text.wholeMatch(of: #/(\d+) (d|mo|y)-(\d+) (d|mo|y)/#),
           let a = Double(m.1), let ua = unit[String(m.2)], let b = Double(m.3) {
            let lower = a * ua, upper = end(b, String(m.4))
            return lower < upper ? lower..<upper : nil
        }
        return nil
    }

    /// Why a band would highlight for the wrong age, or nil when it fits.
    private static func ageBoundaryProblem(_ band: LabBand) -> String? {
        if AgeBand(rawValue: band.age) != nil { return nil }
        guard let within = band.within else { return "\"\(band.age)\" has no \"within\"" }
        guard let range = dayRange(of: band.age) else {
            return "cannot read age label \"\(band.age)\" (use \"Day N\", \"A–B d|mo|y\" or \"A d–B mo\")"
        }
        let outer = dayRange(of: within)
        guard range.lowerBound >= outer.lowerBound, range.upperBound <= outer.upperBound else {
            return "\"\(band.age)\" crosses the edge of \(within.rawValue)"
        }
        return nil
    }

    /// Every lab band has an age that resolves to an `AgeBand`, no two
    /// bands of one analyte share an age label and sex (two rows for the
    /// same age with conflicting limits), no limit is negative, and every
    /// limit displays exactly as stored. Several finer bands inside one
    /// `AgeBand` all light up together by design.
    func testEveryLabBandIsUniqueAndShownAsStored() throws {
        for lab in try registry("labs", as: [LabTest].self) {
            XCTAssertFalse(lab.bands.isEmpty, "\(lab.id): no bands")
            if let note = lab.note {
                XCTAssertFalse(note.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(lab.id): empty note")
            }
            let keys = lab.bands.map { "\($0.age)|\($0.sex?.rawValue ?? "all")" }
            XCTAssertEqual(Set(keys).count, keys.count, "\(lab.id): two bands share an age and sex")
            for band in lab.bands {
                XCTAssertFalse(band.age.trimmingCharacters(in: .whitespaces).isEmpty, "\(lab.id): band without an age")
                // A finer label must name the AgeBand it sits in, or the row
                // could never light up for the card's chosen age.
                XCTAssertNotNil(band.ageBand, "\(lab.id) \(band.age): finer band without \"within\"")
                if AgeBand(rawValue: band.age) != nil {
                    XCTAssertNil(band.within, "\(lab.id) \(band.age): \"within\" on a band that is already an AgeBand")
                }
                for value in [band.low, band.high].compactMap({ $0 }) {
                    XCTAssertGreaterThanOrEqual(value, 0, "\(lab.id) \(band.age): negative limit")
                    XCTAssertEqual(LabBand.parse(LabBand.format(value)), value, "\(lab.id) \(band.age): limit \(value) would display as \(LabBand.format(value))")
                }
            }
        }
    }

    /// A pearls block holds at least one non-empty line.
    func testEveryPearlsBlockIsWellFormed() throws {
        for card in try allCards() {
            for block in card.blocks {
                guard case .pearls(let b) = block else { continue }
                XCTAssertFalse(b.items.isEmpty, "\(card.id): pearls has no items")
                for item in b.items {
                    XCTAssertFalse(item.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(card.id): empty \(item.k.rawValue)")
                }
            }
        }
    }

    /// A guideline_compare cites only registered documents (so every
    /// position shows a society and year), has at least one row, no topic
    /// twice, and every row states at least one non-empty position.
    func testEveryGuidelineComparePositionExists() throws {
        let guidelineIDs = Set(try registry("guidelines", as: [Guideline].self).map(\.id))
        for card in try allCards() {
            for block in card.blocks {
                guard case .guidelineCompare(let b) = block else { continue }
                XCTAssertFalse(b.rows.isEmpty, "\(card.id): guideline_compare has no rows")
                let topics = b.rows.map(\.topic)
                XCTAssertEqual(Set(topics).count, topics.count, "\(card.id): guideline_compare repeats a topic")
                for row in b.rows {
                    XCTAssertFalse(row.topic.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(card.id): guideline_compare row without a topic")
                    XCTAssertFalse(row.positions.isEmpty, "\(card.id): '\(row.topic)' has no positions")
                    for (id, text) in row.positions {
                        XCTAssertTrue(guidelineIDs.contains(id), "\(card.id): '\(row.topic)' cites '\(id)', not in guidelines.json")
                        XCTAssertFalse(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(card.id): '\(row.topic)' has an empty position for '\(id)'")
                    }
                }
            }
        }
    }

    /// A case block shows registry cases on their own card: at least one
    /// id, none twice, each in cases.json and written for this card (a case
    /// about another card's problem would teach the wrong algorithm).
    func testEveryCaseBlockResolvesToItsCard() throws {
        let cases = try registry("cases", as: [ClinicalCase].self)
        let byID = Dictionary(cases.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        for card in try allCards() {
            for block in card.blocks {
                guard case .cases(let b) = block else { continue }
                XCTAssertFalse(b.caseIds.isEmpty, "\(card.id): case block lists no cases")
                XCTAssertEqual(Set(b.caseIds).count, b.caseIds.count, "\(card.id): case block repeats a case")
                for id in b.caseIds {
                    guard let c = byID[id] else {
                        XCTFail("\(card.id): case '\(id)' not in cases.json")
                        continue
                    }
                    XCTAssertEqual(c.card, card.id, "\(card.id): case '\(id)' belongs to '\(c.card)'")
                }
            }
        }
    }

    /// Every case in cases.json has a stem, a question and an answer, and
    /// is shown by a case block on its card — no orphan cases.
    func testEveryCaseIsCompleteAndShown() throws {
        var shown = Set<String>()
        for card in try allCards() {
            for block in card.blocks {
                if case .cases(let b) = block { shown.formUnion(b.caseIds) }
            }
        }
        for c in try registry("cases", as: [ClinicalCase].self) {
            for (field, text) in [("stem", c.stem), ("question", c.question), ("answer", c.answer)] {
                XCTAssertFalse(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(c.id): empty \(field)")
            }
            if let teaching = c.teaching {
                XCTAssertFalse(teaching.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, "\(c.id): empty teaching — omit the key instead")
            }
            XCTAssertTrue(shown.contains(c.id), "\(c.id): not shown by any case block")
        }
    }

    // MARK: Gate rules (§3.2–§3.3) — see ContentGate

    private func manifestEntries() throws -> [ManifestEntry] {
        let url = try XCTUnwrap(bundle.url(forResource: "manifest", withExtension: "json", subdirectory: "Content"))
        return try Manifest.decode(from: Data(contentsOf: url))
    }

    func testEveryCardIsReachableFromHomeInTwoSteps() throws {
        let cardsByID = Dictionary(uniqueKeysWithValues: try allCards().map { ($0.id, $0) })
        for violation in ContentGate.unreachableCards(manifestEntries: try manifestEntries(), cardsByID: cardsByID) {
            XCTFail(violation)
        }
    }

    func testNoPathwayOutcomeIsADeadEnd() throws {
        for url in jsonFiles("Pathways") {
            for violation in ContentGate.deadEnds(in: try decode(Pathway.self, url)) {
                XCTFail(violation)
            }
        }
    }

    func testEveryAlgorithmCardFollowsTheAnatomy() throws {
        for card in try allCards() {
            // Only a card whose old sections are frozen in the fixture, or a
            // card born in the key (`bornInKey`), may let its key stand in
            // for them (FoldedSectionsTests).
            let keys = FoldedSectionsFixture.keyCarriedCardIds.contains(card.id)
                ? card.keyIds.compactMap { DecisionKey.load(keyId: $0, bundle: bundle) } : []
            for violation in ContentGate.anatomyViolations(of: card, keys: keys) {
                XCTFail(violation)
            }
        }
    }

    /// Never fails: prints a warning per guideline not checked for over 12
    /// months, so the daily log shows what to re-check (§6).
    func testFreshnessWarnsOnOldChecks() throws {
        let guidelines = try registry("guidelines", as: [Guideline].self)
        for warning in ContentGate.staleGuidelines(guidelines, now: Date()) {
            print("warning: freshness: \(warning)") // tools/test.sh surfaces these lines
        }
    }

    // MARK: Presentation

    func testEveryGridTitleFitsTheCardTile() throws {
        for card in try allCards() {
            XCTAssertLessThanOrEqual(card.gridTitle.count, 25, "\(card.id): add a gridTitleOverrides entry")
        }
    }
}
