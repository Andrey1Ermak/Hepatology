# print/ — static reference of the decision keys

A printable, light-theme view of every card's **Algorithm** key with all branches open at once (F-2026-12-06-2, D-2026-12-07-1). This is reference material for reading and printing. It is **not** part of the app and never goes into the bundle.

| File | What |
|---|---|
| `keys/<card_id>.pdf` | One card's whole key: steps numbered 1, 2, 3… breadth-first from the start; answers `1a`, `1b`…; each answer ends in `→ N` (next step) or an outcome with its urgency label and links |
| `HepReference-keys.pdf` | All keys in app order, one card per sheet |
| `keys/manifest.json` | sha256 of each page's HTML — the staleness check |
| `trees/<card_id>.docx` | The same key as one Word tree (trunk and branches `├── │ └──`), every branch open, editable in Word. Same step numbers and answer letters as the PDF (D-2026-12-10-3) |
| `HepReference-trees.docx` | All trees in app order, one card per page |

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
```

The Word trees need nothing but Python: the .docx is written directly and is byte-for-byte reproducible, so the check compares bytes. Fonts: Avenir Next for text, Menlo for the tree lines (fixed width keeps the trunk straight; both ship with macOS).

The PDFs need Google Chrome (headless; `CHROME=<path>` overrides). The check compares page content, not PDF bytes, so it runs without Chrome.

## Why here

Top-level `print/` sits next to `design/` and `reports/`. `ios/` would put the PDFs in the bundle, `library/` holds other people's PDFs that are never committed, and `design/` holds style references rather than product.
