# ref_norms — Age-Based Liver Test Norms (draft)

Reference card A (task: day 13). Lessons: 01-01 Reading the liver panel, 01-02 Bilirubin, 01-14 Block 1 synthesis.
Sources checked 2026-10-29 (newer versions: none found for BSG 2018, Häberle 2019, AASLD 2025, NASPGHAN/ESPGHAN 2017).

## Rule for the card
Publish a number only where a guideline or a primary population study gives it and we read it in the primary text.
Everything else: "Limited data — use your laboratory's age- and sex-specific range" (D-2026-10-29-1).

## What is published (labs.json)
| Analyte | Bands | Source | Status |
|---|---|---|---|
| ALT | 11–18 y: F ≤ 22, M ≤ 26 U/L (health-based ULN; AASLD applies it from age 10) | AASLD 2025 (Xanthakos, Hepatology 2025;82:1352–94); SAFETY 2010 | Verified (day 8) |
| ALT < 10 y | not published | Closed by the AASLD 2025 full text (library note, p. 17–19): no validated cut-off under 10 y; > 30 U/L is only the convention of population studies, not an AASLD threshold (applied 2026-12-27) | Keep "no validated cut-off — read against the lab range" |
| Direct bilirubin | not in labs.json — a disease threshold, not a ULN: info note "> 1.0 mg/dL (17 µmol/L) abnormal at any total" | NASPGHAN/ESPGHAN 2017 (Fawaz, JPGN 2017;64:154–68) | Verified (abstract + lesson 01-02 slide 7, 01-14) — clinical review B1 |
| AFP (term infants) | Blohm 1998 Table 1, 95.5% interval, ng/mL: day 0 9,120–190,546; days 1–6 one row each (7,943–165,959 … 4,037–84,334); day 7 3,524–73,621; 8–14 d 1,480–58,887; 15–21 d 575–22,910; 22–28 d 316–6,310; 29–45 d 30–5,754; 46–60 d 16–1,995; 61–90 d 6–1,045; 91–120 d 3–417; 121–150 d 2–216; 151–180 d 1.25–129; 181–720 d 0.8–87 (shown as two rows, 6–12 mo and 1–2 y, same interval) | Blohm MEG et al. Pediatr Hematol Oncol 1998;15:135–42 | Verified (full text table) |
| Ammonia | > 28 d: ≤ 50 µmol/L | Häberle 2019 ("assuming an upper normal limit of 50 μmol/L") | Verified (full text) |
| Ammonia neonate | no row — note only: no guideline ULN; hyperammonemia definitions > 80 to > 110 (Spanish consensus 2022: > 110); above the lab range in a sick newborn = abnormal, repeat at once | Bélanger-Quintana A et al. Nutrients 2022;14:2755; Häberle 2019; Savy 2018 | Clinical review B2 |

## Lab-dependent (qualitative rules + CALIPER example rows)
- **GGT** — highest in newborns, falls over the first year to low childhood values; a GGT "normal for age" in a cholestatic infant is the finding (PFIC1/2, bile acid synthesis defects). Lesson 01-01 slide 7; BSG 2018.
- **ALP** — follows the growth plate: high through childhood, peaks in puberty (girls earlier than boys), adult values by late teens. An adult ULN makes every growing child look cholestatic. Isolated high ALP → GGT first. Low ALP for age is also abnormal (hypophosphatasia, zinc deficiency, Wilson ALF). Lesson 01-01 slides 8, 12; BSG 2018.
- **AST** — higher in newborns; also from muscle and red cells. Lesson 01-01 slide 2.
- **Total bilirubin** beyond the newborn nomogram — no pediatric guideline limit; use the lab range.
- **CALIPER — applied 2026-11-26 (library note colantonio_2012_caliper, full text Table 1; D-2026-11-26-1):** AST (without P5P), GGT and ALP rows published in labs.json as **one laboratory's example intervals** (Abbott ARCHITECT, healthy Toronto children, 2.5th–97.5th percentiles, ages in completed years: "1 to < 11 y" → "1–10 y"); own lab_norms block in ref_norms; note on every analyte "your lab's range first; the ULN calculator does not use these rows" (finer age labels — c_uln reads only whole AgeBand rows; test `testAssaySpecificIntervalsAreNeverTheCalculatorULN`). Spanning bands → `within` by majority of years (ALP 10–12 y → teen; AST 7–11 y → child).
- **Not taken from CALIPER:** ALT (the ALT table is the health-based AASLD cut-off; CALIPER without P5P is similar for teens — F 22, M 24 — and 25 U/L at 1–12 y, a lab interval, not a cut-off: D-2026-10-24-1 stays); direct and total bilirubin (≥ 1.0 mg/dL disease threshold rule, clinical review B1 of day 13 — a "0.71 normal" row next to it invites misreading); AST with P5P (12–18 y row did not extract cleanly); albumin (not on this card).

## Ammonia sampling (Häberle 2019; Bélanger-Quintana 2022)
- Free-flowing venous sample; no tourniquet; not capillary.
- Crying, struggling, convulsions and poor processing raise it falsely.
- On ice; to the lab at once; analyze within 1 hour.
- Hemolysis falsely raises it.

## Pearls
- Direct ≠ conjugated: the 1.0 mg/dL cut-off is for direct bilirubin; conjugated assays read lower — use your lab's conjugated cut-off (lesson 01-02 slide 5).
- AFP at birth is in the tens of thousands and halves about every 5 days in the first month; adult levels are not reached by age 2. Preterm infants run higher. Follow the trend.
- A normal ammonia virtually excludes a urea cycle disorder in a symptomatic newborn, not in an older child (Häberle 2019).
- ALT 22/26 is a health-based cut-off (95th percentile in healthy-weight teens), not the lab's reference interval.
