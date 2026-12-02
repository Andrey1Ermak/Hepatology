# Animations

Teaching GIFs that will be attached to cards as material (one folder per animation).
Not bundled into the app yet: when a card starts showing one, copy the GIFs into the
app's resources at that point.

## Layout

```
design/animations/
├── README.md          ← this file
├── render.js          ← page → PNG frames (headless Chrome)
└── <id>/              ← snake_case, named after the topic (e.g. alagille_jag1)
    ├── <id>.html      ← source: time-driven SVG, also a player (Space = pause, ←/→ = ±1 s, theme toggle)
    ├── <id>_light.gif ← for light mode
    └── <id>_dark.gif  ← for dark mode
```

## Format (iPhone card)

- Canvas **360 × 480 pt (3:4 portrait)**, exported **@2x → 720 × 960 px**, 12 fps, infinite loop.
  One-frame reference maps may be taller (e.g. `bile_pfic_map`: 360 × 640 pt → 720 × 1280 px); `render.js` reads the size from the SVG `viewBox`.
- Two exports per animation: **light** and **dark**. Backgrounds are the `background` token
  (`#FFFFFF` / `#121417`), so the GIF blends into the screen.
- Style strictly per CLAUDE.md §12 "Clinical Editorial": Avenir Next only; colors from §12.2
  (`navy`, `blue`, `ink`, `muted`, `surface`, `rule`, `crit`, `urg`, `ok`, `gap`, `onSolid`).
  Captions are section blocks (`surface`, 4 pt `navy` top stripe) in `hepTakeaway` (Bold Italic).
- No scene titles, counters or legends; label structures right next to them.
- Target ≤ 3 MB per GIF.

## Export

```bash
# once, in any scratch folder
npm i puppeteer-core@22.15.0
pip install imageio-ffmpeg   # provides an ffmpeg binary if Homebrew ffmpeg is absent

# per theme
mkdir -p /tmp/frames_light
NODE_PATH=<scratch>/node_modules node design/animations/render.js \
  design/animations/<id>/<id>.html /tmp/frames_light light
ffmpeg -y -framerate 12 -i /tmp/frames_light/f%04d.png \
  -vf "split[a][b];[a]palettegen=max_colors=160:stats_mode=full[p];[b][p]paletteuse=dither=none:diff_mode=rectangle" \
  -loop 0 design/animations/<id>/<id>_light.gif
```

Repeat with `dark`. Check a few frames of both GIFs before committing.

## Catalog

| id | Topic | Length | Scenes |
|---|---|---|---|
| `alagille_jag1` | JAG1–Notch signaling and Alagille syndrome | 44.5 s | gene & protein · Notch signaling · bile duct development · haploinsufficiency |
| `bile_secretion` | Physiology of bile secretion (lesson 05-01) | 55 s | hepatocyte: NTCP → FXR → BSEP (~1000× uphill) → MDR3 micelles · cholangiocyte: CFTR/AE2 and the bicarbonate umbrella (pH 7.4 vs 6.4) · enterohepatic circulation (2–4 g, 4–12×/day, 95% via ASBT, FGF19) · logic of low vs high GGT |
| `bile_pfic_map` | One-frame map: bile formation and where each genetic cholestasis blocks it (lesson 05-01) | 24 s | sinusoid → two hepatocytes (NTCP, OATP1B1/3, OSTα/β·MRP3/4, FXR/SHP, CYP7A1, MYO5B/Rab11a) → canaliculus (BSEP, FIC1, MDR3, MRP2, tight junction) → duct (CFTR, AE2, GGT); tags for PFIC1–5, MYO5B, USP53, synthesis defects, NTCP deficiency, Rotor, Dubin–Johnson, ductal genes; key by serum GGT |
| `alagille_pruritus` | How cholestatic itch becomes a nerve signal | 24 s | one stacked frame: nerve ending (MRGPRX4 and LPAR → Gq → PLC → TRPA1/TRPV1) · generator potential and spikes · spinal itch relay (NPPB → GRP → GRPR → lamina I) |
| `pfic1_fic1` | Etiology of PFIC1 / FIC1 deficiency (lesson 05-02) | 30.5 s, 360 × 360 pt (720 × 720 px) | one fixed stage, no step chip, captions or explanatory text; arrow callouts name CDC50A, sphingomyelin, cholesterol and a phosphatidylserine followed as FIC1 carries it into the inner leaflet: blood · one hepatocyte whose bile-facing side is a concave half-circle drawn as a lipid bilayer with one FIC1 and one BSEP · lumen · one flat cholangiocyte (CFTR); ER as three cisternae top-left. Phases change only the objects on it: FIC1 + CDC50A from the ER to the membrane · FIC1 flips PL inward, tight SM/cholesterol outer leaflet, BSEP pumps · FIC1 lost: asymmetry lost, cholesterol extracted, BSEP fails, bile acids back up to blood (↓CFTR proposed) |
| `pfic2_bsep` | Etiology of PFIC2 / BSEP deficiency (lesson 05-03) | 30.5 s, 360 × 360 pt (720 × 720 px) | same fixed stage as `pfic1_fic1` plus NTCP; FIC1 stays normal. BSEP leaves the ER for the canalicular membrane · NTCP brings bile acids in, BSEP pumps them uphill into the lumen, water follows (callouts: bile acid, water follows) · BSEP lost (dashed empty slot), a misfolded copy held in the ER, bile flow stops, NTCP keeps importing so bile acids pile up in the hepatocyte, cell tints toward injury, bile acids spill into blood; the cholangiocyte is spared |
| `pfic_bsep_fic1` | BSEP deficiency, then FIC1 deficiency, in one loop (lessons 05-03, 05-02) | 20 s (BSEP 0–8.2 s, FIC1 8.2–20 s), 360 × 360 pt (720 × 720 px), ≈ 1.7 MB per GIF | one stage (NTCP throughout, no ER, no CFTR; NTCP, FIC1 and BSEP drawn at the same size; no CDC50A; protein names only beside the membrane). New proteins appear in the top-left corner of the cell at their membrane size and move to the canalicular arc; a protein not in the membrane leaves plain bilayer in its place (FIC1 and BSEP mirrored about the top of the arc), and those lipids make way when it arrives. The canaliculus and duct hold bile only between the first bile acid going through BSEP and BSEP failing, in each part. NTCP uptake is the same stream in both parts; trapped bile acids arrive through NTCP and fill the whole cell evenly. BSEP part: no FIC1; BSEP arrives; 2 export cycles; BSEP turns grey and crossed, a bile acid stalls, the cell fills (no colour change), spill into blood. FIC1 part: FIC1 arrives; sphingomyelin/cholesterol callouts and one phosphatidylserine flip; 2 export cycles; FIC1 fails, cholesterol extracted, BSEP fails, the cell fills. Seams: the BSEP part ends with BSEP in place; the FIC1 part ends with both proteins leaving into bilayer, where the loop starts |
| `pfic3_mdr3` | Etiology of PFIC3 / MDR3 deficiency (lesson 05-04) | 10.8 s, 360 × 360 pt (720 × 720 px), ≈ 0.6 MB per GIF | same stage and rules as `pfic_bsep_fic1` (NTCP, BSEP working throughout; MDR3 in FIC1's place). MDR3 appears in the cell corner and moves into the membrane (lipids make way) · MDR3 flops a phosphatidylcholine to the outer leaflet and into the lumen, where BSEP's bile acids take it into a mixed micelle (callouts: phosphatidylcholine, mixed micelle); bile in the canaliculus only after the first BSEP export · MDR3 fails (grey, crossed) while BSEP keeps exporting: micelles give way to free bile acids (callout), cholesterol crystallises (callout), free bile acids injure the cholangiocyte's luminal membrane (red marks) — high GGT; the hepatocyte does not fill with bile acids · back to the opening state |
| `pfic_bsep_fic1_mdr3` | BSEP, then FIC1, then MDR3 deficiency in one loop (lessons 05-03, 05-02, 05-04) | 33.4 s (BSEP 0–12.8 s, FIC1 12.8–24.6 s, MDR3 24.6–33.4 s), 360 × 360 pt (720 × 720 px), ≈ 1.8 MB per GIF | `pfic_bsep_fic1` followed by `pfic3_mdr3` on the same stage. The four canalicular proteins sit 40° apart and mirror-symmetric about the top of the arc — FIC1 210° ↔ ABCG5/G8 330° (cholesterol exporter, drawn as two halves), MDR3 250° ↔ BSEP 290° — with their names just above them on the cytoplasm side; cholesterol crosses ABCG5/G8 the way phosphatidylserine crosses FIC1 (along the leaflet to the protein, across, then out); they arrive right after BSEP at the start of the loop, from the same corner (BSEP, MDR3, ABCG5/G8), and stays in place and working through the FIC1 part; it fails only in the MDR3 part, which therefore has no arrival phase. Normal bile is drawn as mixed micelles only, in every part, and every normal secretion cycle is shared: a bile acid leaves through BSEP while MDR3 flops a phosphatidylcholine out and ABCG5/G8 exports a cholesterol, and the three meet in the lumen as a mixed micelle. In the MDR3 part ABCG5/G8 keeps exporting cholesterol after MDR3 fails; with no micelles it goes into the cholesterol crystals. Every third inner-leaflet head is phosphatidylcholine (purple), always visible; the membrane callouts (phosphatidylcholine, sphingomyelin, cholesterol, phosphatidylserine) appear once, together, on the first still-normal secretion cycle of the loop and stay ≈ 3 s; that first cycle runs at the pace of FIC1's phosphatidylserine flip (≈ 1.8 s through the membrane); in the FIC1 part only the phosphatidylserine carried in by FIC1 is labelled again. When BSEP has stopped but MDR3 still works (BSEP part, and the FIC1 part after BSEP fails), MDR3 keeps flopping phosphatidylcholine out and ABCG5/G8 keeps exporting cholesterol, but no micelles form. ABCG5/G8 is never knocked out, so it works in every part. Phosphatidylcholine has its own colour (purple `pcm`, light #7A3EA8 / dark #C49BEB — kept far from the orange of phosphatidylserine in both themes), also inside every mixed micelle, so it is not confused with phosphatidylserine. Seams: the BSEP part ends with BSEP in place; the FIC1 part ends with FIC1 leaving and BSEP staying; the MDR3 part ends with MDR3 and BSEP leaving into bilayer, which is where the loop starts |
