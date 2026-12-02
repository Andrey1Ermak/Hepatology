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
| `pfic_bsep_fic1_mdr3` | BSEP, FIC1 and MDR3 deficiency in one loop (lessons 05-03, 05-02, 05-04) | 32.4 s (BSEP 0–13.8 s, FIC1 13.8–23.6 s, MDR3 23.6–32.4 s), 360 × 360 pt (720 × 720 px), ≈ 2 MB per GIF | One fixed stage: blood with NTCP, one hepatocyte whose bile-facing side is a concave half-circle drawn as a lipid bilayer, the canalicular lumen, one flat cholangiocyte; no ER, no step chip, captions or structure labels; proteins drawn at the same size; names just above each protein, mirror-aligned (left-half names end at their protein, right-half names start at theirs, at the same distance). NTCP sits on the vertical centre line of the membrane. The four canalicular proteins sit 40° apart and mirror-symmetric about the top of the arc in like-for-like pairs — lipid movers FIC1 210° ↔ MDR3 330°, ABC exporters ABCG5/G8 250° ↔ BSEP 290°. The loop opens with an empty arc; BSEP, MDR3, ABCG5/G8 and FIC1 arrive one after another from the top-left corner (a protein's place is plain bilayer until it arrives) and stay in the membrane until the end of the loop, when they all leave into bilayer. Normal bile is mixed micelles only: in each normal cycle a bile acid leaves through BSEP, a phosphatidylcholine through MDR3 and a cholesterol through ABCG5/G8 (cholesterol crosses the way phosphatidylserine crosses FIC1), and they meet in the lumen as a micelle; the canaliculus holds bile only between the first micelle and BSEP failing. Every third inner-leaflet head is phosphatidylcholine (purple `pcm`, light #7A3EA8 / dark #C49BEB). Membrane callouts appear once, on the first, slowed cycle, ≈ 3 s: phosphatidylcholine and cholesterol follow the molecules MDR3 and ABCG5/G8 carry out (moving cholesterol drawn exactly like membrane cholesterol); sphingomyelin and phosphatidylserine point at the membrane. BSEP part: BSEP turns grey and crossed, a bile acid stalls, NTCP keeps importing and bile acids fill the whole cell evenly, spill into blood; MDR3 and ABCG5/G8 keep working without forming micelles. FIC1 part: phosphatidylserine flip through FIC1 (callout), then FIC1 fails, asymmetry lost, cholesterol extracted, BSEP fails (grey and crossed), the cell fills. MDR3 part: MDR3 fails while BSEP keeps exporting — each micelle in the stream is replaced by one free bile acid (same amount, same flow), cholesterol from ABCG5/G8 crystallises in a row in the left part of the lumen (two-line callout), the cholangiocyte is injured (three marks). No bile-flow arrow |
| `pfic_new_genes` | The new PFIC genes: FXR, MYO5B, TJP2 and ZFYVE19 deficiency in one loop (lesson 05-05) | 33.3 s (normal BSEP supply + FXR 0–10.8 s, MYO5B 10.8–17.8 s, TJP2 17.8–25.8 s, ZFYVE19 25.8–33.3 s), 360 × 360 pt (720 × 720 px), ≈ 2.2 MB per GIF | Same fixed stage and proteins as `pfic_bsep_fic1_mdr3` (FIC1, ABCG5/G8, MDR3 always in the membrane and working; BSEP's place is plain bilayer when it is absent), plus, in parts 1–2 only, a small nucleus with FXR (top-left) and the myosin Vb motor MYO5B (waiting below it, label under the motor) — they fade out once BSEP is back in the membrane and fade in again at the start of the loop; tight junctions in the lateral space on both sides of the cell, and four primary cilia on the cholangiocyte. Shows that the new genes break secretion around the pumps rather than in them. Part 1, normal then FXR: a bile acid from NTCP binds FXR, BSEP leaves the nucleus, MYO5B picks it up and carries it to the membrane and returns, micelles form; then FXR fails (grey, crossed), the next bile acid changes nothing, BSEP is turned over and not replaced, bile acids fill the cell and spill into blood. Part 2, MYO5B: MYO5B is crossed; FXR still switches BSEP on and BSEP leaves the nucleus, but no motor takes it, so it stays beside the nucleus (labelled) and the cell fills. TJP2 part: BSEP works; TJP2 fails at both junctions (strands come apart, crossed), bile acids leak from the lumen between the cells into blood and the bile stream weakens. ZFYVE19 part: bile keeps flowing (open ducts); the basal bodies fail, the cilia are lost and the cholangiocyte is injured (three marks). No step chip, captions or flow arrow |
| `pfic_all_genes` | All PFIC mechanisms in one loop: FXR and MYO5B, then BSEP, FIC1, MDR3, then TJP2 and ZFYVE19 (lessons 05-02 to 05-05) | 67.3 s (opening + FXR + MYO5B 0–24.4 s, BSEP 24.4–33.2 s, FIC1 33.2–43.0 s, MDR3 43.0–51.8 s, TJP2 51.8–59.8 s, ZFYVE19 59.8–67.3 s), 360 × 360 pt (720 × 720 px), ≈ 4.5 MB per GIF | Built from `pfic_new_genes` and `pfic_bsep_fic1_mdr3` on one stage (tight junctions and cholangiocyte cilia throughout; MDR3 injury marks between the cilia). Opens on an empty arc: FIC1, MDR3 and ABCG5/G8 arrive from the top-left corner; then the nucleus with FXR and the MYO5B motor appear and the normal BSEP supply is shown (bile acid binds FXR → BSEP leaves the nucleus → MYO5B carries it to the membrane → micelles); its first cycle is slowed and carries the one-time membrane callouts (sphingomyelin, phosphatidylserine, cholesterol, phosphatidylcholine, ≈ 3 s), which the BSEP part no longer has. FXR deficiency: FXR crossed, BSEP turned over and not replaced, a faded crossed BSEP behind the nucleus, the cell fills. MYO5B deficiency: MYO5B crossed, BSEP is made but sits on the motor going nowhere (labelled), the cell fills; BSEP then returns to the membrane and the nucleus and MYO5B leave. The BSEP, FIC1 and MDR3 parts follow with all four proteins already in place (MDR3 repaired at the end of its part, nothing leaves); TJP2 and ZFYVE19 follow, and at the end all four proteins leave into bilayer. The source animations are unchanged |
