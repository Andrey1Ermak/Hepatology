# print/ — static reference of the decision keys

A printable, light-theme view of every card's **Algorithm** key with all branches open at once (F-2026-12-06-2, D-2026-12-07-1). This is reference material for reading and printing. It is **not** part of the app and never goes into the bundle.

| File | What |
|---|---|
| `keys/<card_id>.pdf` | One card's whole key: steps numbered 1, 2, 3… breadth-first from the start; answers `1a`, `1b`…; each answer ends in `→ N` (next step) or an outcome with its urgency label and links |
| `HepReference-keys.pdf` | All keys in app order, one card per sheet |
| `keys/manifest.json` | sha256 of each page's HTML — the staleness check |
| `trees/<card_id>.docx` | The same key as one Word tree (trunk and branches `├── │ └──`), every branch open, editable in Word. Same step numbers and answer letters as the PDF (D-2026-12-10-3) |
| `HepReference-trees.docx` | All trees in app order, one card per page |
| `tables/<card_id>.docx` | Review table of **every** card, reference cards included: the key as a table (each column is the next step, each row a branch) with all text of the card in the cell where it is used. Made for reading and feedback (D-2026-12-17-3) |

Every sheet repeats the card title, sources, "Checked MM/YYYY" and status (DRAFT / REVIEWED) on each printed page, as in the card header.

## Source of truth

Built only from the JSON the app ships: `Content/Cards/<id>.json`, `Content/Keys/<id>.json`, `Registry/guidelines.json` (source line and Checked month), calculator titles from `NumericCalcRegistry.swift` and the calculator JSON. Nothing is drawn by hand.

## Rebuild

```bash
python3 tools/print_keys.py           # rebuild what changed (tools/test.sh runs this)
python3 tools/print_keys.py --force   # rebuild everything
python3 tools/print_keys.py --check   # fail if a PDF is stale or missing (tools/test.sh in the CI workflow)
python3 tools/print_keys.py --html /tmp/keys   # HTML only, no Chrome

python3 tools/print_trees.py           # Word trees: rebuild what changed (tools/test.sh runs this)
python3 tools/print_trees.py --check   # fail if a .docx is stale or missing (CI)

python3 tools/print_tables.py          # review tables: rebuild what changed (tools/test.sh runs this)
python3 tools/print_tables.py --check  # fail if a .docx is stale or missing (CI)
```

The Word trees need nothing but Python: the .docx is written directly and is byte-for-byte reproducible, so the check compares bytes. Fonts: Avenir Next for text, Menlo for the tree lines (fixed width keeps the trunk straight; both ship with macOS).

The PDFs need Google Chrome (headless; `CHROME=<path>` overrides). The check compares page content, not PDF bytes, so it runs without Chrome.

## Why here

Top-level `print/` sits next to `design/` and `reports/`. `ios/` would put the PDFs in the bundle, `library/` holds other people's PDFs that are never committed, and `design/` holds style references rather than product.

## Review tables (`tables/`)

- **Where a text stands.** Steps, answers, outcomes, notes and orders come from the key. Sections outside the key (Why, Guidelines, Test yourself; First contact, Don't miss and Pearls until they are folded in) are placed by `tools/print_tables_map.json`: `kind` + the first words of the text (`starts`) → `step`, `answer` (first words of its label) and, rarely, `cell: "answer"` for the left cell. Ids and words, not numbers, so renumbering breaks nothing.
- **Nothing is lost.** A text without a valid line is printed under the table as "Not placed yet", and the tool prints a warning. The build stops if any text of the card is missing from the document.
- **Colored labels** name the section a text comes from. Red flags are left out on cards with a key: that block is the hidden rollback, and its content is in the key.
- A branch deeper than six columns, or a long step in a narrow column, continues in the next table.
- The files are generated: comments and edits made here are overwritten. Keep a commented copy elsewhere, or write the feedback in `DECISIONS.md`.
