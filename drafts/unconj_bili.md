# unconj_bili — Unconjugated Hyperbilirubinemia (card 6)

Status: draft → JSON 2026-11-04 (day 19). cat `jaundice`, acu `rt`, ages infant/child/teen, entry `lab`.
Lessons: 01-02 (Bilirubin, read correctly), 01-14 (block 1 synthesis). Plan: block 1, days 2 and 14.
Links (§4.5): → neo_jaundice (1), gallbladder (21) — not built yet, add on their day; c_conj_bili — not built; ref A `ref_norms` ✓; ref E — not built.

## Sources (guidelines.json)
- aap_2022_hyperbili — Kemper AR et al. Pediatrics 2022;150:e2022058859 (prolonged jaundice: breastfed 3–4 wk, formula-fed 2 wk → total + direct/conjugated; review newborn screen — hypothyroidism, galactosemia, tyrosinemia; G6PD when TSB rises despite phototherapy, rises suddenly or after a decline, or escalation of care; DAT if maternal antibody screen positive/unknown; breast-milk jaundice up to ~3 months (AAFP 2023 summary); direct > 1.0 / conjugated > 0.3 abnormal (lesson slide 7)). No newer version found (checked 2026-11-04).
- naspghan_espghan_2017_nc — direct > 1.0 mg/dL pathological at any total (1A).
- bsg_2018_lft — isolated raised bilirubin: Gilbert commonest; fasting repeat with FBC and split bilirubin; anemia → retics/LDH/haptoglobin; unconjugated > 40 µmol/L → consider Crigler–Najjar and genetics (adult text, not a graded recommendation).
- maruo_2016_ugt1a1 — GS 2.8 ± 1.1, intermediate 5.2 ± 2.2, CN-2 12.9 ± 5.1 mg/dL; continuum; 163 Japanese patients.
- bosma_1995_gilbert — A(TA)7TAA homozygous; allele frequency 40% (Amsterdam controls); activity ~30%.
- kaplan_1997_g6pd — G6PD-deficient: normal promoter 9.7%, heterozygous 31.6%, homozygous 50% vs controls.
- strauss_2020_cn1 — CN1: +4.3 ± 1.1 mg/dL/day; kernicterus 4/28 (14%) days 14–45; TSB ≥ 30 or B/A ≥ 1.0 mol/mol; phototherapy after day 13 → 3.5×; 9.2 h/day; +0.46 mg/dL/yr; 17 transplanted.
- dantiga_2023_cn_gene — AAV8-UGT1A1 phase 1–2, 5 patients, higher dose off phototherapy ≥ 78 wk.

## 1. Red flags
- Jaundice with poor feeding, lethargy, high-pitched cry, arching or abnormal tone → ED now (acute bilirubin encephalopathy) — AAP 2022.
- Infant: unconjugated bilirubin rising day by day without hemolysis → admit: phototherapy now, bilirubin:albumin, call hepatology (Crigler–Najjar I) — Strauss 2020, lesson case 4.
- Known Crigler–Najjar with fever, vomiting or fasting → same-day bilirubin + albumin; hepatology today — lesson slide 9.
- Pallor, dark (tea) urine, breathlessness, rapid heart rate → ED now (acute hemolysis; G6PD crisis).
- Coombs-negative hemolysis + jaundice in a sick child → acute Wilson: INR, call transplant center (consistent with ast_isolated).
- Direct > 1.0 / conjugated > 0.3 (infant) or above lab range (older child) → not this card.

## 2. Age
Two branches: infant 1–12 mo; child/teen 1–18 y. Newborn < 28 d → neonatal team and AAP 2022 phototherapy thresholds (card 1 later).

## 3. Algorithm
Infant: (1) conjugated? never divide; (2) sick? (3) hemolysis? (4) newborn screen, thyroid, feeding; (5) thriving breastfed → breast-milk jaundice, recheck; still jaundiced by 3 months / bilirubin high or rising → hepatology + UGT1A1 sequencing.
Child/teen: (1) conjugated? (2) sick? (3) hemolysis? (4) drugs (atazanavir); fasting/illness; (5) repeat when well and fed: ≤ ~5 mg/dL, normal CBC/retics/enzymes → Gilbert, no genetics; persistently > 5 → hepatology, UGT1A1 sequencing (CN-II/intermediate) — threshold = expert opinion from Maruo distributions (D-2026-11-04-1).

## 4. First contact
Total + direct/conjugated (know the method); ALT, AST, ALP, GGT, albumin; CBC, retics, smear, LDH, haptoglobin; DAT; G6PD (falsely normal during/after hemolysis, after transfusion, in heterozygous girls — published 2026-12-26 as a pitfall, BSH 2020 via ARUP/Merck; repeat interval not published until BSH full text, library bsh_2020_g6pd); infant: newborn screen, TSH/fT4.

## 5. Don't miss
Hemolysis (G6PD, spherocytosis, immune); Crigler–Najjar I/II; hypothyroidism in infant; pyloric stenosis (icteropyloric syndrome — jaundice in 14.3% of HPS, Hua 2005; Gilbert promoter, Trioche 1999 — published 2026-12-26 in step infant_screen); acute Wilson; conjugated disease hidden by a large total; pigment gallstones with chronic hemolysis.

## 6. Why
Five steps (lesson slide 2); newborn load (slide 3); delta absent in unconjugated; Gilbert ~30% activity; continuum.

## 7. Pearls
Never divide (Harpavat 2011 via lesson); East Asian *6 missed by TA-repeat test; Gilbert + G6PD (Kaplan); fasting doubles; irinotecan/atazanavir; hemolyzed sample lowers direct; albumin beside bilirubin; phenobarbital > 30% fall in CN-II; phototherapy fails in adolescence.

## 8. Guidelines compare
Rows: when to fractionate in infants (AAP vs NASPGHAN); threshold for genetics (BSG > 40 µmol/L vs app > 5 mg/dL expert); confirming Gilbert (BSG fasting repeat vs lesson repeat when well); G6PD testing.

## 9. Cases
c1 lesson case 2 (teen Gilbert); c2 lesson case 4 (CN I) adapted to infant presentation; c3 G6PD + Gilbert-type infant / breast-milk jaundice vs hemolysis; c4 lesson Q4-style "ratio" trap.

## Review log (2026-11-04)
Round 1: 7 blocking (pale stools same-day; infant bilirubin ceiling; < 28 d route; child "sick?" first, dark urine/AST/ALP caveats; BSG cell; Maruo range; expert-opinion labels) + 10 non-blocking — all fixed except pyloric stenosis and G6PD false-normal caveat (backlog: need sources). "Up to 3 months" breast-milk jaundice — not found in AAP text, not published.

## Inbox

### 05-12 · PFIC XII: Unconjugated hyperbilirubinemias — Crigler–Najjar I and II (synced 2026-12-02)
Light sync (no safety change to the published card — reviewer to confirm). Everything below → publish at the next card pass, after source check.
- **New source → guidelines.json at publish:** Chinese Medical Association (CMA) expert consensus on inherited hyperbilirubinemia — Zheng S et al. J Clin Transl Hepatol 2026;14(1):83–95, doi 10.14218/JCTH.2025.00440 (online 26 Dec 2025; the lesson calls it "2025") — VERIFIED by journal page and news summary (abstract level). Covers Gilbert, Crigler–Najjar, Dubin–Johnson, Rotor; genetic analysis first-line or definitive for Crigler–Najjar; liver transplant the only cure, consider before irreversible neurologic damage. The consensus defines type I by total bilirubin ≥ 342 µmol/L (≈ 20 mg/dL) — TODO(verify) full text (open access) before publishing any number. First dedicated document; NASPGHAN/ESPGHAN 2017 and EASL 2024 do not cover unconjugated disease (lesson slide 17: verdict GAP).
- **Phenobarbital threshold — DISCREPANCY (→ publish, decide by source):** published pearl says "> 30%" (lesson 01-02); lesson 05-12 says "fall of at least 25%" (Jansen 1999; CMA consensus). Literature uses both (~25% most cited; > 30% in some reviews); no guideline fixes one cut-off. Both separate type I (no response) the same way, so not a safety issue. At publish: check the CMA full text and Jansen 1999; likely wording "falls by about a quarter or more" + type I "no response"; record in DECISIONS.
- **Phenobarbital trial — baseline first (slides 7, 8, 21):** at least two stable pre-treatment bilirubin levels, then a defined course, then remeasure on the same schedule; without a baseline type II cannot be called. Course length and dose not given by the lesson — TODO(verify), do not publish a dose.
- **Grey zone (slide 13; expert opinion):** ranges overlap and response can be partial → manage as type I until a convincing response is documented. Missense genotypes do not reliably predict phenotype — the phenobarbital response is the functional readout.
- **Sequencing:** sequence the UGT1A1 coding exons, not only the promoter TA repeat (already a published pearl for *6; extend to Crigler–Najjar). Send fractionated bilirubin, hemolysis screen, thyroid and UGT1A1 in parallel, not in series (slide 16).
- **Mild Crigler–Najjar can still scar the liver:** Junge N et al. Children 2023;10:1431 (PMC10527646 — VERIFIED full text): 14 patients homozygous for c.115C>G p.(His39Asp), median bilirubin 146 µmol/L (≈ 8.5 mg/dL); 7 of 14 had severe fibrosis or cirrhosis (6 transplanted, median age 12.4 y; 1 died without transplant); bilirubin at diagnosis did not predict it; GGT was the only associated marker. Authors: specialized follow-up every 6–12 months. → pitfall: "mild" type II is not a reason to stop following the liver (fibrosis assessment).
- **Bilirubin:albumin targets (Strauss 2006 Pennsylvania cohort, via lesson slide 12):** molar ratio < 0.5 in neonates, < 0.7 in older children and adults; total < ~350 µmol/L (≈ 20 mg/dL) as the registry-era ceiling. TODO(verify) Strauss 2006 Eur J Pediatr 165:306–19. Same clinic as the published Strauss 2020 (Clinic for Special Children, Lancaster PA) — populations likely overlap; the two drift rates are not independent findings, word them as one series at publish. Card already uses ratio ≥ 1.0 as the admit flag (Strauss 2020) — keep; targets go to Why.
- **Registry (van der Veere 1996, Hepatology 24:311–15 — TODO(verify) abstract):** 57 type I patients; 26% brain damage; 37% transplanted, mean age 9.1 y; transplanted with brain damage 14.3 ± 5.9 y vs without 5.9 ± 5.4 y; of 7 transplanted with damage, 2 improved, 4 stayed impaired, 1 died. → Why: transplant timing is set by the child's age and trajectory, not by a bilirubin number.
- **Phototherapy has an expiry date (slides 5, 12, 18):** surface area per kg falls, skin thickens, adherence falls in adolescence; bilirubin drifts up (~0.8 mg/dL/yr in Strauss 2006; 0.46 in Strauss 2020 — published; same clinic, overlapping series). If bilirubin drifts, check lamp irradiance and exposed surface before blaming the disease; plot the trend.
- **Adjuncts:** oral calcium phosphate with feeds; orlistat −9% mean, > 10% in 7 of 16 (Hafkamp 2007 Pediatr Res 62:725–30 — VERIFIED abstract: randomized double-blind crossover; enrolled only patients older than 7 years → no infant data). Neither enough alone.
- **Intercurrent illness = free-bilirubin emergency:** fever, dehydration, fasting, sepsis, anesthesia; avoid albumin-displacing drugs (ceftriaxone, sulfonamides — published). Type II: kernicterus rare but reported in crises → give every type II patient a written plan (diagnosis, usual bilirubin, drugs to avoid).
- **Surveillance:** hearing, tone, upward gaze every visit (chronic encephalopathy may present as dystonia, high-frequency hearing loss, upward-gaze palsy); pigment gallstones — about half of the Strauss 2006 cohort had cholecystectomy (TODO(verify)).
- **Gene therapy update:** D'Antiga NEJM 2023;389:620–31 (published) + durability letter NEJM 2026;395:1870–2, doi 10.1056/NEJMc2603129 (VERIFIED by sponsor press release only): benefit persisted at 4 years in the 3 high-dose patients (lesson: 2 off phototherapy, 1 on reduced — TODO(verify) letter). Pivotal phase enrols from 10 years; NCT06641154 (AAV8, 3 months–10 years) — TODO(verify). Published Why says "durability in a growing liver is unknown" — still true for children; add adult 4-year data at publish. Do not defer transplant planning for gene therapy (trap, slide 18).
- **Auxiliary partial liver transplant:** Shanmugam NP et al. JIMD Rep 2019;45:29–36 (online 2018; PMID 30311140): 13 grafts, 5 for type I, 100% patient and graft survival at median 32 months — VERIFIED (abstract); "off 8–15 h/day phototherapy" not in the abstract — TODO(verify); keeps native liver for future gene therapy (hedge, unproven). → also post_lt Inbox.
- **Opening case (slide 2) → case c5 candidate:** term 12-day-old, 26 mg/dL, direct 0.4, no hemolysis, normal liver, phenobarbital started by covering team without baseline → teaching: baseline first, sequence UGT1A1, transplant conversation in the first year if no response.
- **Guideline_compare candidates:** rows "Who manages Crigler–Najjar" (GAP: no NASPGHAN/ESPGHAN/EASL document; CMA consensus only), "Transplant timing" (CMA: proactively before neurologic damage — ALIGNED with registry).
- **Added after clinical review (2026-12-02):**
  - Slide 3 rule: unconjugated fraction > ~85% with normal ALT and GGT and no reticulocytosis → an enzyme problem (UGT1A1), not the liver. Typical ranges: type I 18–44 mg/dL, type II 6–24 mg/dL — they overlap (Jansen 1999 via lesson — TODO(verify)).
  - Crisis rescue: exchange transfusion or plasmapheresis remove bilirubin from the circulation (slide 4). → publish one line in the "known Crigler–Najjar with fever/fasting" red flag (call hepatology; exchange if rising despite intensive phototherapy) — wording and threshold need a source.
  - Expert-centre outcomes (Strauss 2006, TODO(verify)): no bilirubin-induced neurologic injury in 20 patients / 200 patient-years, mean bilirubin 16 ± 5 mg/dL, molar ratio 0.44, 4 of 20 transplanted → supports "phototherapy is dosed like a drug" (irradiance, surface area, hours).
  - Gene therapy detail: the low dose (2 × 10¹² vg/kg) failed; the high dose needed sirolimus + steroids; mild ALT rises in 4 of 5 treated with steroids (D'Antiga 2023). Hepatocyte infusion (Fox 1998) and mRNA (mice) — background only.
  - Infant pathway step 5 (expert opinion): a thriving breastfed baby is rechecked when bilirubin is "well below the phototherapy threshold"; a baby still > 15 mg/dL at 2 weeks may pass that test. → publish: add "and below about 15 mg/dL" (lesson slides 8, 21 — expert opinion; label as such).

### 07-02 · Wilson disease II: clinical phenotypes in children (synced 2026-12-20)
Published key consistent (child_hemolysis: "DAT negative or low ALP: think acute Wilson disease"). Candidate:
- **Episodic Coombs-negative hemolysis can precede liver signs by years** (7% of > 300 patients in Walshe's series, mean age 12.6; Alkhouri 2023) — a teen with unexplained recurrent DAT-negative hemolysis gets liver tests and ceruloplasmin even if well. → pearl → publish at next revision (TODO(verify) Walshe figure)
