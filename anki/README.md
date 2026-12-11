# anki/ — one Anki deck built from the app's cards

`HepReference.apkg` is a single collection deck built from the same JSON the app ships (D-2026-12-10-3, D-2026-12-10-4). It is study material, **not** part of the app, and never goes into the bundle. Every card in the app (except About) is a subdeck; new and changed cards change the deck in the same run that changes them. Only this one deck is kept in the project: there are no per-card .apkg files.

| File | What |
|---|---|
| `HepReference.apkg` | The deck: `HepReference::<NN category>::<NN card>::<level>` |
| `cards/<card_id>.md` | Readable preview of every note of a card, for review on GitHub |
| `state.json` | Content hash and modification time of every note: the staleness check |

## Taught top-down, like reading the tree

A card with a decision key has four subdecks. Anki serves them in this order, so the key is learned the way it is read: first the whole, then the steps, then the branches, then the details.

| Subdeck | Notes | What it does |
|---|---|---|
| `0 Intro` | `intro_overview` | The whole key as a tree, to read once |
| | `intro_tour` | One card per step: the steps already passed and the answer that led here → which step comes next, with all its answers |
| `1 Map` | `key_map` | Cloze: the steps in order, each with the answer that leads to it |
| | `map_recall` | "Walk the whole key in your head" → the tree. Grade yourself |
| `2 Branches` | `key_step` | Cloze: one step; each answer's destination hidden in turn |
| | `key_fwd` | Answer at a step → what to do, with the urgency label |
| | `key_next` | Answer that continues → which step is next |
| `3 Details` | `key_notes`, `key_rev` | What to check at a step; outcome → which situations lead to it |
| | `workup`, `dontmiss`, `list`, `pearl`, `case`, `guideline`, `table`, `note`, `norm` | First contact, Don't miss, pearls and pitfalls, Test yourself cases, guideline positions, tables, notes, age norms |

From `1 Map` on, every key card shows **"you are here"**: the steps passed with the answer taken at each, and the current step highlighted. Step numbers and answer letters (1a, 2c…) are the same as in `print/`. Cards without a key (reference cards, cards still on the old pathway) keep their notes in the card's own deck. Red flags have no notes of their own: each flag is an answer of the key's "Is the child sick?" step.

Tags: `hep::card::<card_id>`, `hep::type::<type>`, `hep::level::<0–3>`, `hep::cat::<category>`.

## How to use (Anki only)

1. **File → Import** `HepReference.apkg` (Anki desktop, or AnkiMobile / AnkiDroid directly). Sync to have it everywhere.
2. Deck options for `HepReference` (once): **New card gather order — Deck**; **New card sort order — Order gathered**. Then new cards come card by card, level by level. The deck and subdeck names are numbered so that this is the app order.
3. To meet one key: tap its subdeck (or only `0 Intro`). To study everything in order: tap `HepReference`. New cards per day sets the pace.
4. After the app changes, import the new `HepReference.apkg` again. Each note has a stable GUID: changed notes are updated in place and keep their review history, new notes are added. Keep "Update notes: if newer".
5. A note removed from the app is not deleted by an import. `cards/*.md` lists every current GUID.

## Rebuild

```bash
python3 tools/anki_deck.py           # rebuild if any note changed (tools/test.sh runs this)
python3 tools/anki_deck.py --check   # fail if the deck is stale (CI)
```

Standard library only (sqlite3 + zipfile). A note keeps its modification time until its content changes, so Anki updates only what really changed.
