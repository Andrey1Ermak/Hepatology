# c_leipzig — Leipzig score (Wilson) (draft)

score_calc, task: day 42 (trigger 07-14). Inbox is filled by daily lesson sync (§3.4). Build only from Ferenci 2003 (Liver Int 2003;23:139–42) as reproduced in AASLD 2022 / EASL–ERN 2025 — TODO(verify) every item and band against the primary table.

## Inbox

### 07-14 · Block 7 synthesis (synced 2027-01-01)
- Bands in the lesson: ≥ 4 highly likely, 2–3 probable; two variants score 4; only normal liver copper subtracts. Leipzig ≥ 4: 98% / 97% in 142 children at King's (Koppikar 2005, referral cohort). Case 2: ceruloplasmin 15 (1) + urine 52 µg (1) + one variant (1) = 3 → do not treat on a soft 3. Role: AASLD algorithm first, ESPGHAN frame, EASL–ERN "cornerstone" → DIFFERS.
- **Built 2027-01-01 (day 42)** — `Content/ScoreCalcs/c_leipzig.json`; bands and wording: D-2027-01-01-1.

### 07-06 · Wilson disease VI: fulminant Wilson disease (synced 2026-12-25)
- **Not for ALF (→ help text):** Leipzig is a diagnostic score; in acute liver failure copper tests are distorted (ceruloplasmin falls, urine copper rises in all ALF, biopsy unsafe) — the prognostic tool is the New Wilson Index (Dhawan 2005), a separate score. Note under the calculator: "Acute liver failure: use the bedside ratios and call the transplant center; do not wait for a score."

### 07-05 · Wilson disease V: the genetics of ATP7B (synced 2026-12-23)
- **ATP7B item (→ calculator help text):** "two variants" scores 4 only if both are pathogenic (ACMG class 4–5) and in trans (parents genotyped, EASL–ERN 2025); a VUS should not score. One variant = 1 whether hidden second allele or chance carrier — the score cannot tell them apart.
- **Carrier trap (→ warning under the result):** variant 1 + ceruloplasmin 10–20 (1) + urine 1–2 × ULN (1) = 3 without disease.

### 07-04 · Wilson disease IV: the Leipzig score and liver biopsy (synced 2026-12-22)
- **Items and points (lesson slide 5):**
  - Kayser–Fleischer rings: absent 0, present 2.
  - Neurological symptoms or typical brain MRI: absent 0, mild 1, severe 2.
  - Serum ceruloplasmin: normal (> 20 mg/dL) 0, 10–20 mg/dL 1, < 10 mg/dL 2.
  - Coombs-negative hemolytic anemia: absent 0, present 1.
  - 24-h urine copper (without acute hepatitis): normal 0, 1–2 × ULN 1, > 2 × ULN 2; normal but > 5 × ULN after penicillamine 2.
  - Liver copper (ULN 50 µg/g dry weight): normal −1, up to 5 × ULN 1, > 5 × ULN (> 250 µg/g) 2.
  - Rhodanine-positive granules: present 1 — only if liver copper was not quantified (dimension conditional on "copper not measured").
  - ATP7B: none 0, one variant 1, two disease-causing variants 4.
- **Bands:** ≥ 4 — diagnosis highly likely; 2–3 — probable, more tests; 0–1 — unlikely. EASL calls 2 "unlikely" → show both readings or note. Bands differ across sources (EASL 2012: ≥ 4 established, 3 possible, ≤ 2 very unlikely — per reviewer, from memory) → take bands from Ferenci 2003 Table 1, not the lesson.
- **Urine ULN:** the original score uses the laboratory's ULN (not a fixed number); 100 µg/24 h is the classic diagnostic threshold, not the ULN. Nicastro 2010 scored children with ULN 40 µg/24 h (modified Leipzig, 93% / 91.6%; 90% sensitivity with ULN 100). → the calculator must state which ULN it uses; offer the pediatric 40. (Clinical reviewer 2026-12-22.)
- **Must show (UX):** "Not tested" option for every laboratory item (scores 0 — say so in the verdict: "a low total may mean 'not tested'"); a total of 4 built without a hard item (two variants or liver Cu > 250) gets a caveat line; cholestasis/CDG can reach 4.
- **Reference examples for tests (lesson slide 10, illustrative):** two family variants = 4; ceruloplasmin < 10 + urine > 2 × ULN = 4; ceruloplasmin 10–20 + urine 1–2 × ULN + liver Cu 320 = 4; ceruloplasmin 12 + urine 60 (ULN 40) = 2; sibling with one variant + ceruloplasmin 16 + urine 45 = 3. TODO(verify) against a published worked example.
