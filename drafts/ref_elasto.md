# ref_elasto — Elastography & Fibrosis Scores (draft)

Card not built yet (backlog day 23). Inbox is filled by daily lesson sync (§3.4).

## Inbox

### 03-09 · Biliary atresia: portal hypertension after the Kasai (synced 2026-10-31)
- **Adult Baveno VII rule does not transfer (slides 10, 17, 19):** "LSM < 20 kPa + platelets > 150 → skip screening endoscopy" (de Franchis R et al. J Hepatol 2022;76:959–74) and CSPH "LSM ≥ 25 kPa" are not validated in children; small BA cohorts suggest high negative predictive value only in older children. → Pitfall line on the card.
- **Varices in biliary atresia (lesson cites Chongsrisawat V et al. BMC Gastroenterol 2011;11:41 — TODO(verify)):** liver stiffness 12.7 kPa, AUC 0.89 (sens 84%, spec 77%); APRI 1.92, AUC 0.87. These cut-offs predict varices of any size, not high-risk varices — the lesson: NITs are "poor at excluding high-risk varices". Single cohort — show as an association, not a threshold to act on. (→ c_apri_gpr, built with this card on day 23 — read this entry then.)
- **Spleen stiffness:** MR elastography 9.9 kPa, AUC 0.84, n = 22 (Yoon H et al. WJG 2019;25:367–77 — TODO(verify)) — "promising, small".
- **Post-Kasai use (slide 18, expert framework):** yearly elastography ± spleen stiffness where available; rising stiffness → repeat endoscopy. Cross-link: 03-08 entry in chol_0_3m — LSM > 19.9 kPa at 3 mo predicted liver-related events (Hahn 2013). Not the same as the Baveno "< 20 kPa" rule (adult, skip-endoscopy) — unrelated cut-offs that happen to be close; never merge them.

### 04-03 · Alagille syndrome III: the liver (synced 2026-11-09)
- **Alagille (for a disease line when ref_elasto is next edited):** stiffness correlates with bilirubin, AST, PELD, APRI, spleen; invalid scans common < 2 y (Shneider 2020, n=100 — TODO(verify) citation; registry has Shneider 2016 only). School-age stiffness 10.6 → 12.2 kPa over 2 y, NS (Molleston 2025 — TODO(verify)). APRI > 2.97 for F3–4 in ALGS: sens 61.5%, spec 81.5%; APRI/FIB-4 predicted transplant AUC 0.87/0.84 (Shiau 2020, single pathologist — TODO(verify) all numbers). Show as associations, not thresholds.


### 06-05 · AATD V: natural history (synced 2026-12-09)
- **FIB-4 misses fibrosis in AATD (adult):** at median 49 y, stiffness > 7.2 kPa in 26% Pi*ZZ vs 9% Pi*MM controls, while FIB-4 > 1.3 did not differ (23% vs 19%) (Schramm J Clin Med 2026;15:2553 — TODO(verify)); 2026 multi-society consensus prefers VCTE, ≥ 8 kPa = significant (Loomba 2026 — library note, verified 2026-12-23). → "what distorts / when scores fail" line at next ref_elasto pass; adult data, label as such.

### 06-06 · AATD VI: adult liver disease and Pi*MZ as a modifier (synced 2026-12-10)
- **AATD adults (adult data; Hamesch 2019; Clark 2018; Fromme 2025; Clark UEG J 2025 Delphi; Loomba 2026):** elastography is good for F ≥ 3 (AUROC ~0.92) and mediocre for F2 (~0.70 — GGT 0.77 did slightly better); baseline stiffness predicts liver events at 5 years (AUC ~0.95; APRI 0.92, FIB-4 0.90). Blood scores are poor at finding F2 but fine for event risk. → pearl "stage with stiffness, triage with either"
- **FIB-4 comfort (pitfall):** a low FIB-4 does not exclude F2 in AATD; it only lowers the odds of advanced disease (also 06-05, Schramm 2026). Not validated in children anyway. → pitfall → publish
- **Adult AATD thresholds (expert consensus, adult only):** Loomba 2026 (library note): < 8 kPa low risk (restage 2–3 y), 8–15 kPa intermediate (1–2 y), ≥ 15 kPa likely cirrhosis (yearly + HCC/portal hypertension care); MRE/SWE alternatives, not AATD-validated. The ≥ 10 / ≥ 13 kPa tiers and BMI > 35 ultrasound rule are from the earlier Delphi (Clark UEG J 2025) only — do not merge the two ladders; guideline_compare DIFFERS if both are shown. Do not present as pediatric cut-offs.

### 06-08 · AATD VIII: monitoring the Z child (synced 2026-12-12)
- **Feasibility (FORCE, Shneider Hepatol Commun 2020, 550 children with BA, AATD, Alagille):** valid non-fasted FibroScan 83.3% overall; 62.3% < 2 y, 80.5% 2–5 y, 85.8% 5–10 y, 88.2% ≥ 10 y. Fasting was not required for a valid reading, but a recent feed raises stiffness — keep "fast if possible" on the card; S probe; toddlers fail most. TODO(verify) → "what limits it" line → publish
- **AATD in FORCE:** stiffness 23.8 vs 7.8 kPa with definite vs absent clinically evident PHT; correlated with bilirubin, INR, GGT, APRI, PELD, spleen size and (inversely) platelets, not with AST/ALT/albumin; no AATD pediatric cut-off. → disease row → publish
- **Spleen stiffness: a single-centre cut-off did not travel (Jezequel JPGN 2025, Lille — its own cut-off ≥ 22 kPa, not Sintusek's):** AUROC 0.83 → 0.57 in validation; ≥ 22 kPa sens 90% → 26%. The card shows Sintusek 2019 (≥ 28.9 kPa, AUROC 0.87, list + pearl) without external validation → add "single-centre; another centre's spleen cut-off failed validation (Jezequel 2025)" — do not say Sintusek's cut-off itself failed. → publish (accuracy fix, not safety: the card already says never skip endoscopy on spleen stiffness — kept for the next ref_elasto pass)
- **Trend over threshold in children:** same device and probe; a rise across two visits says more than crossing a line; adult AATD tiers (Loomba 2026: 8 / 15 kPa; Delphi: 8 / 10 / 13 kPa — separate ladders) only from mid-adolescence/handover. → pearl

### 06-14 · Block 6 synthesis (synced 2026-12-18)
- AATD: FIB-4 not validated — at 50, Swedish Pi*ZZ adults had higher stiffness (median 5.9 vs 4.5 kPa) with the same FIB-4; measure, do not calculate; adults: FIB-4 < 1.3 or APRI < 0.5 may rule out (Loomba 2026), no pediatric use. Adult Pi*ZZ tiers: ≥ 8 kPa significant fibrosis; < 8 / 8–15 / ≥ 15 kPa (Loomba 2026, library note); 10–13 kPa → portal hypertension work-up is from the earlier Delphi, not Loomba (the lesson merges them — do not). No pediatric tiers. → pitfall at next ref_elasto edit
