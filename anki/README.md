# anki/ — spaced-repetition decks from the app's cards

Anki decks built from the same JSON the app ships (D-2026-12-10-3). They are study material, **not** part of the app, and never go into the bundle. Every card in the app (except About) becomes a deck; new and changed cards get new and updated notes in the same run that changes them.

| File | What |
|---|---|
| `HepReference.apkg` | Everything: one subdeck per card, `HepReference::<category>::<card>` |
| `decks/<card_id>.apkg` | One card's deck, to add a new card on its own |
| `cards/<card_id>.md` | Readable preview of every note: check it on GitHub before importing |
| `state.json` | Content hash and modification time of every note: the staleness check |

## How to use

1. Anki desktop: **File → Import** → `anki/HepReference.apkg` (or one `decks/<card_id>.apkg`). Sync, and the decks reach AnkiMobile / AnkiDroid.
2. After the app changes, import the new `HepReference.apkg` again. Each note has a stable GUID, so changed notes are **updated in place** and keep their review history; new notes are added. In the import dialog keep "Update notes: if newer".
3. A note removed from the app is not deleted from your collection by an import. Find leftovers with the tag search below; `cards/*.md` lists every current GUID.
4. Two note types are added: **HepReference Basic** (Front, Back, Source) and **HepReference Cloze** (Text, Extra, Source), styled like the app (§12), with a dark theme.

## What each note tests

The same knowledge from several directions, so the whole key is learned, not one path through it. Tags: `hep::card::<card_id>`, `hep::type::<type>`, `hep::cat::<category>` — e.g. a filtered deck on `tag:hep::type::key_fwd` for "situation → action" only.

| Type | Front → back |
|---|---|
| `key_fwd` | Situation (path through the key + the answer) → what to do, with the urgency label |
| `key_rev` | Outcome → which situation leads to it |
| `key_next` | An answer that continues → which step is next |
| `key_step` | Cloze: one step; each answer's destination hidden in turn, the others shown |
| `key_notes` | A step → what to check or keep in mind there |
| `key_map` | Cloze: the skeleton — which step follows which answer |
| `workup` | Cloze: First contact, one test hidden in turn per group |
| `dontmiss` | Cloze: Don't miss — the diagnosis hidden, its clue shown |
| `list` | Other lists: cloze per item, or item → details |
| `pearl` | Pearl or pitfall: its cue → the whole line |
| `case` | Test yourself: stem + question → answer + teaching |
| `guideline` | Guideline topic → each society's position and the verdict |
| `table`, `note`, `norm` | Table row → values; titled note → text; age-based limit from `labs.json` |

Red flags notes get no notes of their own: each flag is an answer of the key's "Is the child sick?" step and is tested there.

## Rebuild

```bash
python3 tools/anki_deck.py           # rebuild decks whose notes changed (tools/test.sh runs this)
python3 tools/anki_deck.py --check   # fail if a deck is stale or missing (CI)
```

Standard library only (sqlite3 + zipfile). A note keeps its modification time until its content changes, so unchanged decks are not rewritten and Anki updates only what really changed.
