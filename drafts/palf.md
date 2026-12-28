# palf — Pediatric Acute Liver Failure (draft)

Card not built yet. Inbox is filled by daily lesson sync (§3.4).

## Inbox

### library · naspghan_2022_palf — NASPGHAN 2022 PALF position paper, full-text note (applied 2026-12-28)
Source level: full text (library/notes/naspghan_2022_palf.md, page numbers there). Position paper — no graded recommendations. Already published and consistent: PALF coagulopathy criterion "INR ≥ 2.0, or ≥ 1.5 with encephalopathy, after parenteral vitamin K" (aatd, alp_isolated, alt_elevated, chol_0_3m, chol_3_12m, chol_low_ggt, inr_prolonged); vitamin K 1 mg (infant) to 10 mg (older teen), never oral, subcutaneous preferred (inr_prolonged, D-2026-12-07-3, D-2026-12-15-1). → publish at build (day of card 13):
- **Definition (→ key step 1, c_palf):** three PALFSG criteria — acute onset without known chronic liver disease; biochemical severe liver injury; coagulopathy not corrected by vitamin K (PT ≥ 15 s / INR ≥ 1.5 with HE, or PT ≥ 20 s / INR ≥ 2.0 regardless; table prints "> 2"). Study entry criteria, now used clinically; PALF can be the first presentation of Wilson or AIH (p. 139).
- **Monitoring (→ orders):** by HE grade — neuro checks q2h → q30 min, glucose q4h or more, liver tests at least twice daily (Table 4, p. 142).
- **Etiology panel by age (→ orders; Table 4):** < 3 mo — blood culture, HSV and enterovirus PCR, adenovirus, HHV-6, parvovirus, ferritin (GALD), newborn-screen confirmation, urine succinylacetone, lactate/pyruvate, acylcarnitines, amino acids, ammonia, maternal HBsAg, HLH screen (sIL-2R, ferritin, triglycerides), Doppler US; 3 mo–18 y — add HAV IgM, HBsAg, EBV, ANA/SMA/LKM, IgG, acetaminophen level, ceruloplasmin + 24-h urine copper (Wilson unlikely < 1 y; enterovirus unlikely > 3 y).
- **Supportive (→ orders on the admit out):** fluids ~90% maintenance, D10 ½NS + 15 mEq K/L, no fixed-electrolyte fluids; glucose 90–120 mg/dL, GIR up to 10–15 mg/kg/min; phosphate > 3 mg/dL; Na 2–3 mEq/kg/day, treat Na < 120 or symptomatic; cultures + broad antibiotics with clinical or biochemical change (pp. 141, 143; Table 5).
- **Coagulopathy (→ pitfall):** no FFP or platelets to fix a number — only for active bleeding or an invasive procedure (TRALI, volume); cryoprecipitate for fibrinogen < 100 mg/dL; rFVIIa used before ICP monitor (cost, thrombosis); TEG often normal (p. 145; Table 5).
- **Ammonia and brain (→ notes, orders):** < 75 µmol/L rarely raised ICP; > 100 on admission independent risk of high-grade HE; > 200 linked to herniation; venous on ice acceptable. Lactulose 0.5 mL/kg/dose (max 30 mL), 2–4 stools/day; rifaximin sparse pediatric data. ICP monitoring considered with grade III–IV coma, ventilation, EEG slowing, rising ammonia or CT edema; goals ICP < 20, CPP > 50 (< 4 y) / > 55 (4–10 y) / > 60 mmHg (> 10 y); mannitol 0.5–1 g/kg (no gain if osm > 320); hypertonic saline to Na 145–155 (pp. 141, 144; Table 5).
- **Etiology facts (→ Why, pearls):** indeterminate 43% in PALFSG (n = 1,144), 48% → 30.8% with standardized order sets; metabolic 28–36% (young); autoantibodies positive in 28%, non-specific — steroids helped only known AIH; non-APAP DILI ~3%, mostly > 10 y; valproate failure with mitochondrial disease contraindicates LT (pp. 146–148).
- **Acetaminophen (→ nac link):** NAC if level > 10 µg/mL or transaminases raised; NAC not beneficial in non-APAP PALF; LT in ~5% (p. 148).
- **GALD (→ neonatal branch):** commonest cause of neonatal ALF; 70–90% preterm; ferritin > 1000; exchange transfusion + high-dose IVIG; IVIG in later pregnancies (p. 147).
- **Wilson ALF:** KF rings in about half; liver copper > 250 µg/g dry weight (p. 149).
- **Prognosis (→ guideline_compare GAP):** King's and LIU not validated when death and LT are separated; no satisfactory tool; PALF up to 10.3% of pediatric LT (p. 146). Transjugular biopsy can be safe and helps indeterminate PALF (p. 141); plasma exchange only as a bridge in children (p. 145).

### 07-07 · Wilson disease VII: the chelators (synced 2026-12-25)
- **Never a chelation gap (→ dontmiss in the etiology step):** stopping chelation (intolerance, non-adherence) can precipitate fulminant Wilson — ask "known Wilson, stopped treatment?" in a teen with ALF. In ALF the path is transplant, not titration.

### 07-06 · Wilson disease VI: fulminant Wilson disease (synced 2026-12-25)
Trigger for the card: lesson 12-14. TODO(verify) against Korman 2008, Dhawan 2005, Feng 2022, Proost 2020, AASLD 2022, EASL–ERN 2025.
- **Recognize in an hour (→ etiology step child/teen):** ALP (U/L):bilirubin (mg/dL) < 4, AST:ALT > 2.2, Hb < 10 with DAT-negative hemolysis, low uric acid; children — AST:ALT ≥ 2.0 more sensitive (Feng 2022). Send ceruloplasmin, serum/urine copper, ATP7B, slit lamp — do not wait for them.
- **Hemolysis + ALF differential:** Wilson; AIH with DAT-positive AIHA (giant-cell hepatitis in infants); G6PD + HAV; HLH; malaria/sepsis/DIC. → dontmiss
- **Prognosis:** New Wilson Index ≥ 11 → list for urgent transplant even without coma; EASL–ERN 2025 — encephalopathy alone is an indication (guideline_compare MATERIAL). Re-score at admission, 24 h and with any change; 8–10 can still need a graft. → calculator decision (NWI not in §4.4 — decide at the build; DECISIONS)
- **Bridge:** high-volume plasma exchange, albumin dialysis, CRRT; trientine low dose from diagnosis. Bridge, not alternative — list in parallel. → orders on the "call transplant center now" outcome

### 07-03 · Wilson disease III: laboratory diagnosis (synced 2026-12-21)
- **Wilson ALF labs (→ sick/etiology step):** ceruloplasmin < 20 had 100% sensitivity but 72.7% specificity in ALF (Spirea 2025, 33 ALF, 24 < 18 y); 66% of 125 liver-failure patients had ceruloplasmin < 20 — a low value in ALF is not diagnostic. REC > 14.4% separated 11 Wilson from 22 others perfectly but took 3–7 days. Save serum for REC before plasma; decide on the transplant call from ALP:bilirubin, AST:ALT, hemolysis and INR — never wait for REC. TODO(verify) Spirea 2025.

### 07-02 · Wilson disease II: clinical phenotypes in children (synced 2026-12-20)
Trigger for the card: lesson 12-14. TODO(verify) against Korman 2008, Dhawan 2005 full texts and AASLD 2022.
- **Wilsonian ALF signature:** Coombs-negative hemolysis, ALP:bilirubin < 4, AST:ALT > 2.2, aminotransferases often < 2,000 U/L, AKI, INR not correcting with vitamin K; ceruloplasmin may be normal; K–F ring in > 50% in mostly adult series, 17% of children with ALF (Güngör 2018) — do not wait for slit lamp. Ratios are a prompt, not proof: small series, and in 40 children with Wilson ALF sensitivity fell to 32.5% (Yasmin 2022, as on the published alt_elevated pearl). Usually adolescent girls. → cause list by age (child/teen) + dontmiss
- **Revised King's Wilson Index ≥ 11** predicts death without transplant (sens 93%, spec 98%, 74 children; Dhawan 2005); recovered children scored ≤ 6. Chelation does not rescue a failing liver; plasmapheresis/albumin dialysis only bridge. → "call transplant center now" outcome; calculator decision at the build (not in §4.4)

### 06-13 · AATD XIII: the differential — Pi*MZ plus another disease; other ER storage diseases (synced 2026-12-17)
Trigger for the card: lesson 12-14. TODO(verify) against Staufner Genet Med 2020 before the build.
- **NBAS deficiency:** recurrent acute liver failure with fever, well between crises; 9 of 10 deaths from liver failure; short stature, optic atrophy, Pelger–Huët cells in some. Treat fever at once (antipyretics early); gene; 6 transplanted with no later crises. → etiology list (infant/child, recurrent, fever-triggered) → publish
- **Pi*ZZ or MZ in ALF:** even a ZZ infant in acute failure needs a second cause looked for (infection, drug, Wilson, NBAS, mitochondrial). MZ alone explains nothing. → pitfall
