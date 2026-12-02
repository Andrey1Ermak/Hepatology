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
  One-frame reference maps may be taller (e.g. 360 × 640 pt → 720 × 1280 px); `render.js` reads the size from the SVG `viewBox`.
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
| `alagille_pruritus` | How cholestatic itch becomes a nerve signal | 24 s | one stacked frame: nerve ending (MRGPRX4 and LPAR → Gq → PLC → TRPA1/TRPV1) · generator potential and spikes · spinal itch relay (NPPB → GRP → GRPR → lamina I) |
| `pfic_all_genes` | All PFIC mechanisms in one loop: FXR and MYO5B, then BSEP, FIC1, MDR3, then TJP2 and ZFYVE19 (lessons 05-02 to 05-05), with the cholangiocyte's bicarbonate umbrella (CFTR, AE2) | 149.1 s (82.7 s of story + a 3.6 s title card before each of the 9 disorders, all played 30 % slower except the bile-acid build-up in the BSEP, FXR, MYO5B and FIC1 parts), 360 × 480 pt (720 × 960 px, the iPhone card format), rendered in Avenir Next: 9.8 MB (light) / 10.4 MB (dark) | The only PFIC animation (the earlier separate PFIC loops were folded into it and removed). Stage: two hepatocytes side by side, split down the middle by their lateral membranes (x 176/184), each holding half of the canalicular half-circle (left: FIC1, ABCG5/G8; right: BSEP, MDR3), one NTCP each (x 95 / 265); the tight junction (two TJP2 plaques, three claudin contacts) sits between them at the top of the canaliculus, in the centre of the picture, and TJP2 failure lets bile acids leak from the canaliculus up the lateral space into the blood. The nucleus with FXR and the MYO5B motor sit in the right cell, where BSEP is made and delivered; FIC1 and ABCG5/G8 arrive from the left cell's top-left corner, MDR3 from the right cell's. Below the lumen, the cholangiocyte has a concave half-circle of the same diameter (centre 180,362) drawn as a bilayer with AE2 (135°, magenta), CFTR (45°, olive) and one primary cilium with ZFYVE19 at its basal body; the lumen strip meets the cholangiocyte without a gap. Opening: FIC1, MDR3, ABCG5/G8 arrive; FXR senses a bile acid, BSEP leaves the nucleus, MYO5B carries it; the first, slowed cycle carries the one-time membrane callouts. FXR deficiency: crossed FXR, a faded crossed BSEP behind the nucleus. MYO5B deficiency: BSEP sits on the broken motor. Then BSEP, FIC1, MDR3, TJP2, ZFYVE19 (all four canalicular proteins leave at the end). Wherever BSEP is absent or broken, MDR3, ABCG5/G8 and FIC1 keep moving their molecules. One colour per protein (BSEP navy, NTCP teal, MDR3 rose, FIC1 green, ABCG5/G8 bronze, FXR violet and round, MYO5B blue, TJP2 sienna, ZFYVE19 indigo, CFTR olive, AE2 magenta). Proteins are symmetric within each cell's quarter of the arc: FIC1 205° ↔ ABCG5/G8 245° (left), BSEP 295° ↔ MDR3 335° (right). Order: after the normal opening comes isolated BSEP deficiency (nucleus, FXR and MYO5B stay on screen, unchanged), then FXR and MYO5B deficiency. Opening callouts start on the label's edge so arrows never cross their own text; the bile acid, cholesterol and phosphatidylcholine rings follow their molecules and merge into one ring around the new micelle; Cl⁻ and HCO₃⁻ are named once. A few free bile acids travel among the micelles. The cholangiocyte works throughout: Cl⁻ leaves through CFTR, AE2 takes Cl⁻ back and releases HCO₃⁻ (diamond), the cilium bends with the bile flow. The Cl⁻ and HCO₃⁻ labels appear together with the membrane labels; once every opening label is on screen the whole picture holds still for 3 s so it can be read. Cholangiocyte (rebuilt): its bilayer has cholesterol and phosphatidylcholine like the hepatocytes'; a translucent HCO₃⁻ film (AE2 colour) lines the luminal half-circle — the bicarbonate umbrella. From the first secretion cycle on, one chain repeats every 2.4 s: the cilium bends with the flow and sends a Ca²⁺ signal from its base to CFTR and AE2; a Cl⁻ leaves through CFTR, runs along the lumen side to AE2 and goes back in along one diagonal while a HCO₃⁻ leaves along the other and joins the umbrella. A free bile acid drifting at the wall is turned away by the umbrella; without it, it enters the membrane (red ring). The 3 s hold catches the Cl⁻/HCO₃⁻ exchange in AE2, labelled with the umbrella. CFTR part: CFTR crossed → no Cl⁻ → AE2 idle (half grey) → umbrella thins → bile acids get in → injury marks on the cholangiocyte; AE2 part: AE2 crossed, Cl⁻ still comes out but is not taken back → same end result. Visual audit (every 1.5 s): membrane stripes stop where the first lipid pair starts in every cell; the umbrella covers the cholangiocyte's whole bile-facing surface (flat tops and half-circle); one injury pattern (marks inside the half-circle) for MDR3, CFTR, AE2 and ZFYVE19; the bile stream runs at y 341, clear of the umbrella; the phosphatidylserine label sits beside its lipid (no longer crossing ABCG5/G8); Cl⁻ is labelled once past the cilium so no arrow crosses another label; no flash is frozen in the hold; trapped bile acids keep off the NTCP names. Final pass: the umbrella is one continuous film (a single path, no overlapping pieces); the hepatocyte membranes are drawn over the lumen so their lower edge shows in full; the blood vessel is as tall as the duct (33 pt), the hepatocytes start 14 pt lower to make room. Title cards: before each disorder (BSEP, FXR, MYO5B, FIC1, MDR3, TJP2, CFTR, AE2, ZFYVE19) the picture stops and blurs, and a card in the protein's colour lists Gene · Protein · PFIC type (OMIM numbering; MYO5B noted as PFIC10, PFIC6 in some lists; CFTR and AE2 marked not PFIC) · best-known variants (ABCB11 p.E297G/p.D482G; NR1H4 p.R176*, p.Y139_N140insK; ATP8B1 p.G308V, p.D554N, p.I661T; ZFYVE19 p.S105*, p.R172*, p.R183*; CFTR p.F508del; ABCB4/TJP2/MYO5B: no founder variant). MDR3 part: the cholesterol from ABCG5/G8 drops down the canaliculus, left of the bile stream, and crystallises in the duct lumen (the cholangiocyte's half-circle), where the four crystals are circled and labelled 'cholesterol crystals'. |
| `basd_synthesis` | Bile acid synthesis disorders (lesson 05-11) as chemistry, not a cell: cholesterol → glyco-/tauro-CDCA, and where each of the 8 disorders stops it | 110.8 s (79 s of story + a 3 s hold on the finished pathway + a 3.6 s title card before each of the 8 disorders), 360 × 480 pt (720 × 960 px), Avenir Next: 7.2 MB (light) / 7.9 MB (dark) | Opening: cholesterol in full (3β-OH, Δ5, C27 side chain labelled), then the four-ring core collapses into a circle with stubs only for the groups that change (C3 left, 7α-OH below, side chain and its end group right; the ring state Δ5 → Δ4 → 5β written inside the circle). The pathway builds top to bottom, one arrow at a time: CYP7A1 (+7α-OH) → HSD3B7 (3β-OH → 3-oxo, Δ5 → Δ4) → AKR1D1, then AKR1C4 (5β, 3α-OH) → CYP27A1 (chain end → COOH, 25R) → + CoA → AMACR (25R → 25S) → ACOX2 · DBP (β-oxidation, C27 → C24) → BAAT (glycine/taurine). Each changed group flashes and keeps its enzyme's colour; arrows are in the enzyme colour; each molecule's name sits in a surface card with a stripe in that colour. BACS is the third line of the CDCA-CoA card (CoA for CDCA back from the gut). CYP8B1 / cholic acid is noted on the third card only (the drawn line ends at CDCA). Disorders (HSD3B7, AKR1D1, CYP7B1, CTX, AMACR, BACS, BAAT, Zellweger): blurred title card (Gene · Step · Blood · Urine MS · Treatment), then a red cross on the arrow, everything downstream fades, the last intact molecule gets a red ring, and a 'BUILDS UP' plate (crit tint, crit top stripe, card-column width) shows the shorthand of what accumulates (changed groups in red), its name and where it is found. CYP7B1 adds the acidic pathway (CYP27A1 → CYP7B1) in a dashed frame and marks CYP7A1 'low in early infancy'; BACS strikes out 'BACS' in its card; Zellweger crosses both AMACR and β-oxidation. |
| `bili_inherited` | Inherited conjugation and transport defects of bilirubin (lessons 01-02, 05-12): Crigler–Najjar type I, Dubin–Johnson, Rotor | 37.5 s (34 s of story + a 3.5 s labelled hold), 360 × 480 pt (720 × 960 px), Avenir Next: 2.6 MB (light) / 2.6 MB (dark) | Same stage as `pfic_all_genes`: two hepatocytes around one canaliculus with the canalicular bilayer, split-pill proteins with coloured bold labels, blood band across the top. Left cell: MRP3 on the blood side, UGT1A1 (split pill; bilirubin passes its slit and two glucuronic acids clip on), MRP2 on the canaliculus. Right cell: OATP1B1, OATP1B3, MRP3, MRP2 — part of the conjugate leaves the left cell by MRP3 and is taken back up downstream by OATP1B (hepatocyte hopping). The canaliculus floor continues the cells' lower membranes; a short central duct opens into the gut, where bacteria turn conjugated bilirubin into stercobilin; a blood band runs below. Molecules: unconjugated bilirubin = orange dot (on grey albumin in blood), conjugated = the dot with two purple glucuronides, stercobilin = brown dot. Opening hold names bilirubin on albumin, the two glucuronic acids at UGT1A1, conjugated bilirubin in the canaliculus. Episodes (no title cards, no disease labels): Crigler–Najjar I (UGT1A1 grey, crossed; unconjugated bilirubin returns to and builds up in the blood), Dubin–Johnson (both MRP2 crossed; conjugate leaves by MRP3 of both cells and builds up in the blood), Rotor (OATP1B1 and OATP1B3 crossed; conjugate from MRP3 is not taken back up and builds up in the blood). |
