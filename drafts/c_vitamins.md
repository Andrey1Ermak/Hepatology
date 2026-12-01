# c_vitamins — Fat-soluble vitamin dosing in cholestasis (calculator draft)

**Built 2026-11-10 (day 25)** — numeric Swift calculator (VitaminsCalc / VitaminsCalcView). Doses verified in the Mouzaki 2019 full text (ESPGHAN site PDF, Table 2 and Table 3) and the Shneider 2012 full text (PMC3428752, Table 1); choices in D-2026-11-10-2. The TODO(verify) items below are closed by that entry: doses = Table 3; D marker < 15 ng/mL (ChiLDReN); E:lipid 0.6 (1–12 y) / 0.8 (older); bilirubin trigger ≥ 2; escalation = Shneider Table 1 (shown as research protocol). Closed: TPGS helps absorb "other fat-soluble vitamins (vitamin D)" (Mouzaki text) — the app names D only. Not published: weekly 50,000 IU D as a recommendation (Mouzaki: "limited available data preclude formal recommendations"); cholestyramine/IBAT-inhibitor interactions (no registered source yet — backlog), MCT 30–60% (not in this calculator), Mouzaki 25-OH D target ("> 20 nmol/L", likely unit error; the calculator shows the ChiLDReN 15–45 ng/mL target instead). Under 2.5 kg the calculator shows no doses, only a caution. Links from cards 2, 3, 4, 5, 29 — at their build.

## Inbox

### 02-13 · Supportive care in the cholestatic infant (synced 2026-10-21)
- Primary source for doses and markers: Mouzaki M et al. JPGN 2019;69:498–511 (joint NASPGHAN/ESPGHAN nutrition paper). Escalation as used in ChiLDREN: Shneider BL et al. Pediatrics 2012;130:e607–14. TODO(verify) every dose below against the full text of both papers before the calculator ships.
- **Starting doses (lesson slide 9):**
  - A: 5,000 IU/day if < 10 kg; 10,000 IU/day if > 10 kg. Excess causes hepatic fibrosis — measure, do not push blindly.
  - D: cholecalciferol 2,000–5,000 IU/day; no agreed upper target.
  - E: TPGS 15–25 IU/kg/day (TPGS also improves absorption of A, D, K).
  - K: 2–5 mg/day orally; 1–10 mg IV when needed (small anaphylaxis risk with IV). TODO(verify) weight/age banding and maximum for IV, and IM vs IV in a coagulopathic infant (hematoma risk), against Mouzaki 2019 and Shneider 2012.
- **Markers of insufficiency:** A — retinol < 20 µg/dL → modified relative dose response; retinol:RBP molar ratio < 0.8 (RBP unreliable in advanced disease). D — 25-OH D < 15 ng/mL (ChiLDREN threshold). E — tocopherol:total lipid < 0.6 mg/g in infants (ChiLDREN threshold) and age 1–12 y, < 0.8 mg/g older; raw serum E misleads when lipids are high. K — INR > 1.2; PIVKA-II earlier if available; normal INR ≠ normal bone K status.
- **Escalation (ChiLDREN):** A up to 25,000–50,000 IU/day or 50,000 IU IM monthly; D 1,200–8,000 IU/day or calcitriol 0.05–0.20 µg/kg/day; E up to 100 IU/kg/day; K by INR — 1.2–1.5 → 2.5 mg/day; > 1.5 → IM 2–5 mg plus daily oral.
- **When to dose separately:** bilirubin ≥ 2 mg/dL → combined TPGS multivitamin fails (0/23 sufficient in all four at 6 months after Kasai; 58% had ≥ 1 insufficiency at 1 month across the cohort). Calculator should flag "bilirubin persistently ≥ 2 mg/dL: dose each vitamin separately and measure each". Lesson wording varies (slide 8 "≥ 2", slide 19 "> 2", chapter "stays above two"); use ≥ 2 as in the Shneider stratification and record the choice in DECISIONS at calculator build.
- **Rhythm:** levels every 3–6 months, monthly if severely cholestatic; red-cell fatty acid profile every 3–6 months (triene:tetraene alone not adequate); recheck 4–6 weeks after any dose change (lesson case).
- Interactions: cholestyramine binds fat-soluble vitamins and UDCA — separate by hours; IBAT inhibitors cause diarrhea → vitamins may fall further.

### 03-11 · Biliary atresia: nutrition and growth (synced 2026-11-02)
- **Starting doses repeated (lesson slide 15, Mouzaki 2019 Table 3):** A 5,000 IU/day < 10 kg, 10,000 IU/day > 10 kg; D cholecalciferol 2,000–5,000 IU/day ("some use weekly 50,000 IU" — lesson, TODO(verify) source before showing); E TPGS 15–25 IU/kg/day; K 2–5 mg/day orally, 1–10 mg IV if INR stays high. Same numbers as the 02-13 entry — still TODO(verify) against the Mouzaki 2019 full text before the calculator ships.
- **Marker conflict to resolve at build:** vitamin D insufficiency — lesson 03-11 uses 25-OH D **< 20 ng/mL**; the 02-13 entry uses **< 15 ng/mL** (ChiLDReN threshold). 03-11 slide 15 labels its < 20 as a ChiLDReN marker; the 02-13 entry labels < 15 as the ChiLDReN threshold — one of them misreads Shneider 2012. TODO(verify) against the Shneider 2012 Methods and Mouzaki 2019 Table 3; record the choice in DECISIONS.
- **Vitamin A toxicity (slide 15):** raised intracranial pressure and liver injury — the calculator must carry a "monitor levels" caution next to any A dose.
- **Vitamin E (slide 15):** serum E alone is falsely normal with high lipids → use E:total lipid ratio (< 0.6 mg/g under 1 year). TPGS forms its own micelles; giving it **with** A and D improves their absorption — show as a tip. (02-13 entry says A, D and K — TODO(verify) which vitamins in Mouzaki 2019.)
- **Vitamin K (slide 15):** INR also reflects synthesis — correction after IV K = deficiency; no correction = synthetic failure (→ inr_prolonged, c_vitk_inr). IV reactions reported.
- **Trigger line for the calculator (slide 14):** total bilirubin > 2 mg/dL predicts deficiency better than serum bile acids (Venkat 2014); with bilirubin > 2 (Shneider 2012), 3/24 sufficient in all four at 3 months, 0/23 at 6 months. Insufficiency despite a TPGS multivitamin + extra K (92 infants, 1/3/6 months): A 29–36%, D 21–37%, K 10–22%, E 16–18%. Lesson wording here is "> 2"; the 02-13 entry already flagged "≥ 2 vs > 2" — decide once at build.
- **Monitoring rhythm (slide 6, Mouzaki 2019 Tables 2–3):** A, D, E, K every 3–6 months, monthly if severe cholestasis (slide 18 step 2: every 1–3 months once bilirubin > 2 mg/dL at 3 months after Kasai — expert framework); essential fatty acids (triene:tetraene) every 3–6 months — risk rises on high-MCT, low-LCT feeds; zinc and iron as indicated (at most every 3 months). Bone: check calcium and phosphate with low D (rickets, fractures).

### 03-14 · Block 3 synthesis: biliary atresia (synced 2026-11-06)
- **Synthesis (slides 9, 16, 18):** 0 of 23 infants with TB ≥ 2 mg/dL sufficient in all four fat-soluble vitamins at 6 months (Shneider 2012/Venkat 2014; consistent with 03-11); MCT 30–60% of fat, always < 80% (self-test: MCT 85% of fat → too much, essential fatty acid deficiency). The 30–60% range is new vs 03-11 ("< 80%") — TODO(verify) against Mouzaki 2019 before publishing the lower bound.
- Energy need ~130–150% of normal (slide 3); weight z −2.1 vs −1.2 at 6 months (DeRusso 2007) — context for the nutrition line, not a dose.

### 04-06 · Alagille syndrome VI: kidney, skeleton, eyes and face (synced 2026-11-12)
- **Bone in ALGS mainly follows cholestasis, not a primary Notch defect (Loomes 2019, ChiLDReN):** size-adjusted density falls as bilirubin and bile acids rise; fractures 28% in a survey cohort, 84% low-trauma (Bales 2010). Candidate caution line: "Fractures or low DXA: correct vitamin D, acidosis, calories and cholestasis before bisphosphonates" — expert synthesis, no guideline; check fits the calculator scope (probably belongs in chol_3_12m, not here).
- **25-OH D every visit and after each dose change; water-miscible forms** (lesson; consistent with existing Mouzaki 2019 rhythm). Lesson: INR-guided vitamin K "covers bone matrix proteins too" — physiological rationale only; a normal INR does not prove full carboxylation of bone Gla-proteins. Do not publish as fact.
- **Interaction to add with the IBAT/cholestyramine item already in backlog:** IBAT-inhibitor diarrhea can lower bicarbonate as well as vitamins; acidosis harms bone (normal-gap acidosis → check urine before blaming the drug; a negative urine anion gap does not exclude proximal RTA).

### 04-07 · Alagille syndrome VII: the pruritus ladder (synced 2026-11-13)
- **Drug interactions for the backlog item (cholestyramine / IBAT):** cholestyramine binds fat-soluble vitamins and UDCA — give them ≥ 1 h before or 4 h after; it can also cause hyperchloremic acidosis in small children → recheck 25-OH D, INR, bicarbonate within weeks. **Rifampin induces vitamin D catabolism** → check 25-OH D on rifampin. Source for the 1 h / 4 h rule: product label (TODO(verify) — register the cholestyramine label before publishing the line).

### 04-08 · Alagille syndrome VIII: IBAT inhibitors (synced 2026-11-14)
- **Class effect on vitamins:** IBAT inhibitors (maralixibat, odevixibat) push bile acid into the colon → less fat-soluble vitamin absorption; pooled maralixibat ALGS data (US label, uncontrolled): fat-soluble vitamin deficiency 26%, fractures 9%; vitamin K is lost too — bleeding reported, and the 2025 labels expanded the bleeding warning → INR in every vitamin check. → On an IBAT inhibitor: vitamins A, D, E and INR at baseline and through treatment; supplement; the label suggests considering stopping if deficiency persists. TODO(verify) label wording before adding an "on IBAT inhibitor" flag to the calculator.
- Cholestyramine binds both IBAT inhibitors → give the IBAT inhibitor ≥ 4 h apart (both US labels; TODO(verify) and register the labels). Reinforces the 04-07 resin-spacing line.

### 04-09 · Alagille syndrome IX: surgical biliary diversion (synced 2026-11-15)
- After any surgical biliary diversion (PEBD, internal, ileal exclusion) less bile reaches the gut → more fat-soluble vitamin and energy loss; lesson: levels and dose adjustment every 3–6 months (practice, expert opinion). PEBD stoma output also loses water, sodium and bicarbonate — not a vitamin issue, but belongs in the same follow-up note.

### 05-01 · PFIC I: physiology of bile secretion (synced 2026-11-21)
- Bile acid synthesis defects: fat-soluble vitamin deficiency out of proportion to the jaundice, no itch, low/normal serum bile acids → urine bile acid mass spectrometry; oral cholic acid often reverses it (lesson slides 15, 21). A low vitamin E with low GGT and no itch is a diagnostic clue, not only a dosing problem.
- IBAT inhibitors, diversion and ileal exclusion drain the bile acid pool (2–4 g, ~95% ileal reabsorption per cycle — Boyer 2013, adult values) → less bile in the gut → monitor vitamins (reinforces 04-08/04-09 entries).

### 05-02 · PFIC II: FIC1 deficiency (ATP8B1) (synced 2026-11-22)
- Bile acid binders (cholestyramine, colesevelam) — used for itch and for post-LT FIC1 diarrhea — bind fat-soluble vitamins and drugs: monitor vitamin levels; separate dosing from tacrolimus and other drugs (lesson slides 10, 15, 18; timing interval TODO(verify) against the product label before publishing a number).

### 05-03 · PFIC III: BSEP deficiency (ABCB11) (synced 2026-11-23)
- Cholestyramine in BSEP deficiency — separate from fat-soluble vitamins (lesson slide 10; same rule as 05-02). Monitor levels and INR in all PFIC on binders. No new doses.

### 05-06 · PFIC VI: BRIC and intrahepatic cholestasis of pregnancy (synced 2026-11-26)
- **Episodic cholestasis (BRIC):** during an attack — parenteral vitamin K if INR raised, check vitamins A, D, E; calories and MCT if steatorrheic (lesson 05-06 slide 12; expert practice). Long attacks (months) behave like chronic cholestasis for vitamin dosing; stop when the attack resolves (TODO(verify) — no source on duration).

### 05-08 · PFIC VIII: IBAT inhibitors in PFIC (synced 2026-11-28)
- **IBAT inhibitors raise vitamin loss (FDA class labeling 2025 — VERIFIED, warning on bleeding from fat-soluble vitamin deficiency):** measure A, D, E and INR at baseline and during treatment; replace vitamin K and act on any bleed (lesson slide 17). Adds weight to debt item 1 (register Livmarli/Bylvay labels). No new doses.

### 05-09 · PFIC IX: Surgery in PFIC (synced 2026-11-29)
- **Before and after biliary diversion (slide 18; synthesis, Expert opinion):** vitamins A, D, E, K and INR before surgery and on follow-up; external stoma also loses water, sodium and bicarbonate — this is fluid/electrolyte care, not a vitamin dose → no new doses.

### 05-11 · PFIC XI: Bile acid synthesis disorders (synced 2026-12-01)
- Synthesis defects: fat-soluble vitamin deficiency early and out of proportion to jaundice; replace A, D, E, K from day one until levels normalize on cholic acid; vitamin E deficiency before diagnosis can leave lifelong areflexia (Gonzales 2018, 4/15 — TODO(verify)). Amidation defects (BAAT, SLC27A5): vitamin deficiency dominates.
- Cholic acid interactions: separate from bile acid resins and aluminium antacids (1 h before or 4–6 h after — Cholbam label, TODO(verify)).
