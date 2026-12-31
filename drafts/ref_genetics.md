# ref_genetics — Genetic Testing (draft)

**Built 2026-11-09 (day 24) → Content/Cards/ref_genetics.json.** Inbox below stays as the reading list for future enrichment.

## Inbox

### 07-13 · Wilson disease XIII: family screening and other copper diseases (synced 2026-12-31)
- **Family screening row (→ publish at next ref_genetics pass, cross-link wilson):** the index child's genotype is the family's screening test — siblings get a targeted test for the two known variants at any age; parents and the patient's own children need full-gene analysis or biochemistry (the partner's variant may differ); an incomplete index genotype sends every relative back to biochemistry. Confirm phase in both parents first (07-05). AASLD 2022 / ESPGHAN 2018 / EASL. TODO(verify) EASL–ERN 2025 wording.
- **Copper look-alikes for the panel (→ "Which panel"):** AP1S1/AP1B1 (MEDNIK), CCDC115/TMEM199 (CDG; transferrin glycoform first), ATP7A (Menkes, X-linked; ~80% by sequencing + ~20% deletion analysis, GeneReviews NBK1413). A Wilson-like panel with ATP7B negative → think of these before calling it "one variant missed". TODO(verify).

### 07-05 · Wilson disease V: the genetics of ATP7B (synced 2026-12-23)
- **Phase (→ "Two variants" row):** two heterozygous variants are a diagnosis only if in trans — genotype both parents (EASL–ERN 2025); a de novo variant or UPD can mislead. Generic rule for every recessive liver gene (ABCB11, ABCB4, ATP8B1, SERPINA1 rare alleles). → publish at build/refresh, TODO(verify) EASL–ERN 2025 wording.
- **One variant + florid phenotype (→ pitfall):** missing allele usually hidden (exon deletions → MLPA/CNV, promoter, deep intronic → RNA); treat on biochemistry, keep searching.
- **VUS (→ existing VUS row):** EASL–ERN 2025 Wilson: VUS not for clinical decisions; upgrade by segregation, functional data, absence from gnomAD, same residue as known pathogenic.
- **Hotspot panels:** founder variants (H1069Q, R778L, M645R, L708P, Sardinian promoter deletion) — a negative hotspot test is not reassuring; mixed or under-sampled ancestry → full gene.
- **Genetic vs clinical prevalence:** ATP7B genotypes 1 in 2,400–7,000 vs clinical ~1 in 30,000 — penetrance; a genotype is a risk, not a disease.

### 07-03 · Wilson disease III: laboratory diagnosis (synced 2026-12-21)
- **Wilson sibling:** test the index patient's two ATP7B variants first; two = affected, one = carrier even with ceruloplasmin 15–16 mg/dL (17.9% of heterozygotes have low ceruloplasmin, Djebrani-Oussedik 2025). In a well sibling, REC ~12% does not outvote two pathogenic variants. Do not start zinc on ceruloplasmin alone. TODO(verify).

### 02-12 · Genetics in the infant (synced 2026-10-20)
- Yield is a property of the patient, not the test: 4.3% (preterm) to 71% (suspected genetic cholestasis) with similar panel or exome technology (slide 4: Togawa 2016, Wang H 2022, Karpen 2021, Hoskins 2026).
- Panel vs genome: GEMINI (Maron 2023, n = 400 infants, both tests on the same sample) — genome 49% vs targeted panel 27%; 95 diagnoses only by genome vs 9 only by panel; urgent turnaround 80 h vs 99 h. Exome and genome performed alike in NSIGHT2; trio vs singleton changed yield by about 1 point.
- Rapid ICU sequencing: ultra-rapid exome median 3 days, 51% yield (Lunke 2020); liver subset — acute liver dysfunction, rapid genome 7/18 (39%) diagnosed, median 4 days (Bonser 2023). **No trial in suspected atresia** — liver data are extrapolated.
- Order with copy-number (del/dup) analysis: whole-gene JAG1 deletions ~6.4% of Alagille probands, NOTCH2 3.6% (Vandriel 2025).
- Alpha-1 antitrypsin is not on every panel → Pi type and level separately.
- VUS is not a diagnosis; one heterozygous ABCB4/ABCB11 variant is a modifier at most (77.5% of a Taiwanese cohort carried ≥ 1 variant — Chen 2019; single variants ~25% of patients vs 26% of controls in another comparison, TODO(verify) source). Phase with parents; re-analyze.
- ACMG (Manickam 2021): exome or genome as first- or second-tier test for congenital anomalies or developmental delay — not a liver-disease recommendation.
- Reanalysis: EASL 2024 at least every 3 years; ACMG (Manickam 2021): laboratory policy, no interval.
- Secondary findings: a genome may report adult-onset actionable genes (ACMG secondary-findings list v3.3, 2025, added CYP27A1) → agree with parents in advance what will be returned. TODO(verify) ACMG v3.3 before publishing.
- Guidelines: NHS England National Genomic Test Directory R14 (rapid trio genome for acutely ill children) — candidate guidelines.json entry; AASLD silent.

### 02-14 · Block 2 synthesis (synced 2026-10-22)
- Rapid genome in parallel with the atresia workup; **never let it delay the cholangiogram**. A result may cancel a Kasai (Alagille with a patent duct), a pending result or VUS may not delay surgery. No guideline states this explicitly (gap, slide 17) → note as "Expert opinion (lesson 02-14)".
- Yield 4% (PN cholestasis) to 71% (genetic phenotype); genome beat panel 49% vs 27% (GEMINI) — consistent with 02-12 Inbox.
- Family referral: after GALD → obstetrics (antenatal IVIG); after familial idiopathic neonatal hepatitis → genetics ("the next pregnancy is also our patient").
- Suspected ARC → genetics, not biopsy.

### 03-02 · Biliary atresia: pathogenesis (synced 2026-10-24)
- Atresia is not a Mendelian disease (slide 14): ADD3/XPNPEP1 locus (GWAS, Garcia-Barceló 2010), GPC1 deletions (Cui 2013), rare biallelic PKD1L1 variants in 5/67 with splenic malformation (Berauer, Hepatology 2019). Common variants shift risk only modestly.
- Whom to test (slides 18, 20): no atresia-susceptibility gene test for the patient, siblings or co-twin (recurrence is rare; 19/19 twin pairs discordant). The cholestasis panel or rapid genome to rule out mimics still runs in parallel (02-14). Identical co-twin: low risk; screen with fractionated bilirubin and stool color. Splenic malformation + situs anomaly → consider a ciliary gene panel (PKD1L1) and echocardiogram; counsel that onset is embryonic. Expert opinion (lesson synthesis).

### 04-01 · Alagille syndrome I: genetics (synced 2026-11-07)
- **Ask whether the panel calls copy-number variants:** ~13% of pathogenic JAG1 variants are whole-gene deletions (CHOP; ~6.4% of all probands in GALA — different denominator), invisible to Sanger and to some exome pipelines (Gilbert 2019; GeneReviews 2024: sequencing detects ~88%). Expert opinion (team generalization, not in the lesson): the same applies to any haploinsufficiency gene on a panel.
- **Microarray** when a deletion is found with developmental delay, hearing loss or autism → size a contiguous deletion (20p12 for JAG1).
- **Variant reinterpretation is real:** of 61 published NOTCH2 variants, 31% fell to VUS and 16% to likely benign under GALA 2025 disease-specific criteria (Vandriel 2025) → old "likely pathogenic" reports deserve reanalysis.
- **VUS tie-breakers:** segregation in parents, targeted phenotype search, functional data; tissue (biopsy) acceptable (EASL 2024 per lesson — TODO(verify)).
- **Parents negative in blood ≠ zero recurrence:** parental mosaicism in at least 8.2% of Alagille families (Giannakudis 2001); germline mosaicism is invisible in blood. Prenatal/preimplantation testing possible once the familial variant is known — a positive result says nothing about severity, and a normal fetal echo does not exclude Alagille syndrome.
- **Variable expressivity:** of 53 carrier relatives, 47% did not meet clinical criteria (Kamath 2003) — clinical criteria were written for probands; cascade-test relatives.
- **Record the exact variant** in the chart: it is needed for cascade testing and any related living-donor work-up.

### 04-02 · Alagille syndrome II: clinical criteria (synced 2026-11-08)
- **A variant lowers the clinical bar:** with a pathogenic/likely pathogenic JAG1 or NOTCH2 variant (or a family history), one feature suffices (GeneReviews 2024; Turnpenny & Ellard 2012). In relatives the variant test is the criterion; the exam measures severity (Kamath 2003: 47% of carrier relatives fail classic criteria).
- **Test early, low threshold:** molecular yield falls with fewer features but never to zero (~1/3 with only 1–2 features — TODO(verify) source, lesson: Exeter/Guegan 2012). EASL 2024: NGS early in unexplained cholestasis, not single-gene Sanger.
- Genotype does not tell which organs are affected: the full systems work-up is the same after a gene diagnosis.

### 04-04 · Alagille syndrome IV: the heart (synced 2026-11-10)
- Candidate for the published card — deferred to the block 4 synthesis (day 36, trigger 04-14) by D-2026-11-10-1: JAG1 variants in ~2% (2/94) of isolated TOF and ~4% (2/50) of pulmonary valve or peripheral pulmonary stenosis without an ALGS diagnosis (Bauer 2010, Hum Mutat 2010;31:594–601) — matters when a parent with an "innocent" murmur is offered as living donor. JAG1 variant type/position does not predict the cardiac phenotype (McElhinney 2002). NOTCH2: cardiac anomaly 64% vs JAG1 92% (Vandriel 2025). TODO(verify) all three against abstracts at build.

### 04-06 · Alagille syndrome VI: kidney, skeleton, eyes and face (synced 2026-11-12)
- **Signs raise or lower the prior; JAG1/NOTCH2 testing makes the diagnosis; a missing sign never excludes ALGS** (lesson rule, slide 14). Candidate pearl at block 4 synthesis (D-2026-11-10-1).
- **NOTCH2 silent signs (GALA 2025):** butterfly vertebrae 3.3%, embryotoxon 18.5%, facies 57.6%, but renal 34.5% (same as JAG1) → order a panel with NOTCH2 even with a normal spine and eye.
- **Facies depends on examiner and ancestry (Lin 2012):** 51.8% agreement among 37 dysmorphologists on Vietnamese faces → never a reason to skip or override the gene test.
- **Gain-of-function NOTCH2 = Hajdu–Cheney syndrome** (osteoporosis, acro-osteolysis; Simpson 2011, Isidor 2011, Nat Genet) — direction of the variant matters; not relevant to ALGS bone, which follows cholestasis.
- **Relatives:** ≥ 1 eye sign in 36% of parents (Hingorani 1999); examine parents (slit lamp, spine film, echo, renal US) and test for the family variant before any living-donor work-up.

### 04-10 · Alagille syndrome X: natural history (synced 2026-11-16)
- Genotype does not predict the liver: JAG1 (902) vs NOTCH2 (34) — fewer heart, eye, spine and face features with NOTCH2, but no native-liver or overall survival difference detected — underpowered, n = 34 NOTCH2 (p = 0.506 per lesson; Vandriel 2025, Liver Int 45:e70251). Use the gene for diagnosis and the extrahepatic search, not the liver forecast. Wide variability within families with the same variant. Counts and "no difference" verified against the abstract 2026-11-16 (Europe PMC); p-value only on the slide.

### 04-11 · Alagille syndrome XI: liver transplantation (synced 2026-11-17)
- **Related donor for ALGS — sequence (slide 12; transplant-centre practice, not a graded protocol):** confirm the recipient's JAG1/NOTCH2 variant → targeted test of the candidate (positive → decline; **blood can miss low-level mosaicism**) → phenotype (echo, slit lamp, spine film, renal US, liver tests) → MRCP + CT angiography → biopsy when the variant is unknown or the picture equivocal. New numbers: New York 1999 (Gurkan) — 2 parent-donor operations aborted at laparotomy for ductopenia despite normal tests; Vanguard — 4 candidates excluded (~11%: 2 family variant, 1 paucity on MRCP, 1 clinical), 29 of 49 donors had an ALGS-specific work-up (MRCP 21, genetics 7, biopsy 1).
- **Kasai-labelled recipients (slide 12):** 31% of Vanguard ALGS recipients had a Kasai, many first labelled BA → whenever the recipient's diagnosis could be ALGS, do an ALGS-specific donor check; once ALGS is confirmed, test the parent (lesson). Genetic testing of the child in that situation — team synthesis. Reinforces the 04-01/04-02/04-04/04-06 donor rule.

### 05-04 · PFIC IV: MDR3 deficiency (ABCB4) (synced 2026-11-24)
- **Heterozygotes are not healthy carriers (slide 4; EASL 2024):** unlike ATP8B1/ABCB11, one ABCB4 variant can cause disease with a second hit — ICP, LPAC, drug-induced cholestasis, adult biliary fibrosis. Current pitfall ("one heterozygous ABCB4 variant does not explain an infant's cholestasis") stays true for the infant; → publish: add "but it matters for the family and the adult" once EASL 2024 wording is checked (at block 5 synthesis: published "One ABCB4 or ABCB11 variant… at most a modifier" + "in an infant; in adults one ABCB4 variant can cause ICP, LPAC or drug-induced cholestasis").
- **Cascade testing (slide 14):** EASL 2024 — offer genetic testing to first-degree relatives of patients with MDR3 deficiency (LoE 2, strong; TODO(verify) p.). Siblings 25% biallelic / 50% heterozygous → test; if positive, elastography and ultrasound. Parents obligate heterozygotes → liver tests, ultrasound, counsel before pregnancy. Asymptomatic heterozygous relatives ~3-yearly review (lesson; TODO(verify)).
- **Missense vs truncating** must be written in the clinic letter: predicts UDCA response and native liver survival (Gonzales 2023 — TODO(verify)).
- **ICP genetics (Dixon 2017, Sci Rep 7:11823 — VERIFIED abstract):** ABCB4 variants in 12/147 (8.2%) women with ICP, all heterozygous; EASL — test if bile acids > 100 µmol/L, recurrent or early-onset ICP (TODO(verify)).
- **guideline_compare candidate:** cascade testing of relatives — EASL recommended vs North American documents silent → MATERIAL.

### 05-05 · PFIC V: the new genes (synced 2026-11-25)
- **→ publish (correctness of the gene list):** card line "High GGT: JAG1, NOTCH2, ABCB4, CFTR, SERPINA1" lacks the high-GGT newcomers with patent ducts — KIF12, ZFYVE19 (ciliopathy/CHF pattern), DCDC2 (lesson slides 3, 12; EASL 2024 Table 5 — TODO(verify) table; Luan 2021 J Med Genet 58:514 — TODO(verify)). Add at next ref_genetics touch or chol_3_12m build.
- **Panel age (slide 15) → publish:** a panel from ~2018 may lack USP53, KIF12, ZFYVE19, SEMA7A → check the gene list before calling a panel "negative". Diagnostic yield VERIFIED: Zheng 2024 (Hepatol Int 18:661; Europe PMC 37314652) — 31% (52/166; includes 18 metabolic diagnoses and 10 phenocopies — not a PFIC-gene yield; abstract: "explaining up to 31%") solved; reanalysis newly solved KIF12 and USP53 cases. Card already has "Genes added after the panel was built (for example KIF12, USP53, ZFYVE19)" — consider adding the Zheng figure.
- **Name the gene, not the number (slide 4):** PFIC numbering past 10 differs between catalogues (e.g., ZFYVE19 called PFIC9 in Pepe 2023); EASL 2024 uses "TJP2 deficiency", "FXR deficiency" → write gene-based names in letters. Candidate pearl.
- **Single-family genes (SEMA7A, LSR, PPM1F, WDR83OS):** a variant in a gene described in one family is a hypothesis — segregation, phenotype fit, functional data; trio testing helps phase a VUS (slides 13, 15).
- **Extrahepatic checklist by gene (slide 17):** FXR — graft steatosis after LT; MYO5B — MVID persists; TJP2 — tumour before listing, lungs, bleeding; USP53 — hearing; KIF12/ZFYVE19 — kidneys. TODO(verify) primary reports.

### 05-06 · PFIC VI: BRIC and intrahepatic cholestasis of pregnancy (synced 2026-11-26)
- **Spectrum rule (lesson 05-06 slide 3):** the same genes give PFIC (biallelic truncating/severe), BRIC (biallelic missense with residual function) and ICP or drug-induced cholestasis (heterozygous ABCB4, ABCB11, ATP8B1, TJP2, ABCC2) → a report of one heterozygous variant in a cholestatic child is not a diagnosis, but it matters for the mother and sisters.
- **ICP genetics (Dixon, Sci Rep 2017;7:11823 — ABCB4 12/147 VERIFIED abstract in Inbox 05-04; total and other genes TODO(verify)):** 26 of 147 women with ICP (18%) carried a potentially pathogenic heterozygous variant — ABCB4 12, ATP8B1 5, ABCB11 4, TJP2 3, ABCC2 2. EASL 2024 per lesson: genetic factors ≈ 20% of ICP; testing offered for bile acids ≥ 100 µmol/L, recurrent or early-onset ICP (TODO(verify) wording).
- **Family history line → publish candidate (pearl, not safety):** ask every family of a child with PFIC/BRIC about itch in pregnancy (mother, sisters); sequencing the child informs the mother's next pregnancy; cascade testing of siblings; a pregnant mother of a PFIC child who starts to itch → obstetric team, bile acids weekly (lesson slide 20; obstetric scope). EASL threshold written "> 100" in Inbox 05-04 and "≥ 100" here (lesson uses both) — settle at verification. → publish at the next ref_genetics synthesis (BB-14) after Dixon 2017 is checked.

### 05-07 · PFIC VII: diagnosing PFIC — IHC, EM, genetics, NAPPED (synced 2026-11-27)
- No safety correction: the published card already has trio/phase ("two variants in ABCB11 in the child alone is a hypothesis"), copy-number analysis, "what a negative result misses", the low-GGT bile acid split and the visible-BSEP caveat (checked 2026-11-27).
- **→ publish (nuance to the pitfall "One heterozygous ABCB4 or ABCB11 variant does not explain…"):** a single heterozygous ABCB11 variant with a convincing phenotype (low GGT, high bile acids) and an absent BSEP stain is a diagnosis to pursue, not to dismiss — Strautnieks 2008 found only one ABCB11 mutation in 7 of 109 families despite complete sequencing (TODO(verify) "7 of 109" — not in the abstract). Next: copy-number analysis, exome/genome, RNA studies for splice and deep intronic variants (lesson slides 10–11). Wording must keep both halves: one variant does not explain it, and does not end the search.
- **Panel yield → "Which test" list:** targeted cholestasis panels 28.1% to 68%, varying with patient selection and the number of genes in the panel (McKiernan 2024, full text PMC10772241 VERIFIED 2026-11-27 — the panel-size point is from the paper, not the slide). Minimum gene list for a low-GGT panel per the lesson: ATP8B1, ABCB11, ABCB4, TJP2, NR1H4, MYO5B, USP53, KIF12 (lesson slide 10; synthesis).
- **Risk alleles → pitfall:** common ABCB11 variants such as V444A raise the risk of intrahepatic cholestasis of pregnancy and drug-induced liver injury; they do not cause PFIC (lesson slide 11; Dixon 2017 cited — TODO(verify) which source carries V444A before publishing).
- **Functional evidence → "Resolving a VUS":** BSEP/MDR3 immunostaining, EM (Byler bile for ATP8B1) and a fitting GGT/bile acid profile count as functional evidence in ACMG classification (Richards 2015 per lesson; EM line → ref_biopsy). Already partly published ("Tissue and biochemistry"); add EM only at the next ref_genetics pass.
- **Logistics pearl:** send parental samples with the child's sample; phase is the step most often missing when a report reaches clinic (lesson slide 10; expert practice).

### 05-10 · PFIC X: Transplantation in PFIC (synced 2026-12-01)
- Published AIBD line is consistent with the lesson (EASL 2024; Jara 2009). Candidate additions at the next pass: risk concentrated in biallelic truncating ABCB11 (Stindt 2016: 7/7; Gardin 2026: 8/15 vs 0/7 mild — TODO(verify) citation); onset often > 5 years after LT → antibodies with any low-GGT cholestasis for life.
- MDR3 parent donor is a carrier → long-term UDCA for the recipient (EASL 2024 LoE 4, strong — TODO(verify) wording).

### 05-11 · PFIC XI: Bile acid synthesis disorders (synced 2026-12-01)
- **Panel content check:** a "low-GGT cholestasis" panel must include HSD3B7, AKR1D1, CYP7B1, BAAT, SLC27A5 (and CYP27A1, AMACR); check that the ordered panel does (lesson slide 16). → publish (row "Low or normal GGT" could add "bile acid synthesis genes: HSD3B7, AKR1D1, CYP7B1").
- Published row "Low GGT with normal or low serum bile acids: send urine bile acids; oral cholic acid treats it" — accurate for single-enzyme defects; caveat for build: AMACR and Zellweger raise GGT; for CTX chenodiol is the specific therapy (FDA 2025); cholic acid also has label data (Cholbam label §14: CTX and AMACR 3 of 3 responders).
- Re-analysis of negative NGS at least every 3 years (EASL 2024 — verified in the full text, see build notes).
- Zellweger: PEX1 ~70%, ≥ 12 other PEX genes.

### 05-12 · PFIC XII: Unconjugated hyperbilirubinemias (synced 2026-12-02)
- **UGT1A1:** for suspected Crigler–Najjar sequence the coding exons, not only the promoter TA repeat (Gilbert test). CMA consensus (Zheng, JCTH 2026;14:83–95, doi 10.14218/JCTH.2025.00440): genetic analysis first-line or definitive for Crigler–Najjar, Dubin–Johnson and Rotor; supportive only for Gilbert.
- **Genotype ≠ phenotype:** missense UGT1A1 variants do not reliably predict type I vs II; phenobarbital response is the functional readout. Homozygous c.115C>G p.(His39Asp): mild bilirubin, yet 7 of 14 had severe fibrosis or cirrhosis (Junge, Children 2023;10:1431 — VERIFIED full text).
- **Pharmacogenetics:** reduced UGT1A1 (incl. Gilbert *28/*28) → irinotecan toxicity, atazanavir jaundice (already published on unconj_bili).

### 05-13 · PFIC XIII: Dubin–Johnson, Rotor and the rare — normal-GGT cholestasis in the adolescent, ARC (synced 2026-12-03)
- **Panel for normal-GGT conjugated jaundice (slide 16; lesson synthesis of EASL 2024 + CMA):** must contain ABCC2, SLCO1B1, SLCO1B3, ATP8B1, ABCB11, TJP2, USP53, MYO5B, NR1H4, VPS33B, VIPAS39 and bile acid synthesis genes. **Published 2026-12-03:** VPS33B and VIPAS39 added to the low/normal-GGT gene line (Gissen 2004, Cullinane 2010 — abstracts verified); ABCC2 line conditioned — neonatal DJ can mimic atresia (Togawa 2018), pale stools → cholangiogram anyway (D-2026-12-03-2). Attenuated ARC (Qiu 2019) — TODO(verify), at chol_low_ggt build.
- **Short-read blind spot:** the Japanese founder SLCO1B3 LINE-1 insertion (6.5 kb, allele frequency ~0.054 — lesson cites Kagawa, Hepatology 2017;65:1065–8; reviewer suspects the frequency is from an earlier Kagawa paper (Hum Mutat 2015) — TODO(verify) the reference) is missed by many short-read pipelines → candidate for the "negative panel" list next to CNV.
- **Rotor is digenic:** complete loss of both OATP1B1 and OATP1B3 (van de Steeg 2012); one gene alone does not cause it → a single SLCO1B1 or SLCO1B3 finding is not a diagnosis.
- **DJ/Rotor genetics first-line, biopsy not routine, no treatment** (CMA consensus, Zheng JCTH 2026 — 99.1% agreement = consensus grade, not evidence grade). Coproporphyrin isomers only for ambiguous genetics.
- **Yield:** exome diagnostic in 5/19 (26%) adults with idiopathic liver disease (lesson slide 16, source not named — TODO(verify) before publishing).

### 06-01 · AATD I: SERPINA1 biology (synced 2026-12-05)
- A1AT note: add that phenotyping misses Mmalton/Siiyama and null alleles; genotype (targeted S/Z PCR checked against the level, sequence if discordant) is definitive (Fromme 2025). → publish at card 28 build, TODO(verify) against EASL 2024.
- Pi*MZ is a modifier, not a "pure carrier": counts with MASLD, alcohol, CF (UK Biobank, Fromme 2025).

### 06-13 · AATD XIII: the differential — Pi*MZ plus another disease; other ER storage diseases (synced 2026-12-17)
- **Pi*MZ with a level far below the MZ range (close to ZZ) → hidden null/rare second allele → SERPINA1 sequencing** (an S/Z kit cannot see it). → line under AATD
- **Single-protein clues before the panel (slide 18):** low fibrinogen + normal INR → FGG; low ceruloplasmin + negative ATP7B → TMEM199/CCDC115/ATP6AP1 (transferrin isoforms first). → "test first" list

## Build notes (day 24, 2026-11-09)
- Sources read: lessons 01-11, 02-12 (+ Inbox 02-14, 03-02, 04-01, 04-02); EASL 2024 full text (general recommendations: NGS early in infants/children; Sanger discouraged except ABCB4 in small-duct PSC; WGS if WES negative; reanalyse ≥ every 3 years; counselling before testing; incidental findings agreed in advance; VUS upgrade via family testing, in vitro data; ALGS biopsy useful with a VUS).
- 20 primary citations checked against Europe PMC/Crossref abstracts (13 confirmed, 5 partly, 2 not in abstract) — see D-2026-11-09-2.
- **Not published (no verified number):** JAG1 whole-gene deletion share (6.4% GALA / ~13% CHOP / 70 of ~700 catalogued, Gilbert 2019); single ABCB4/ABCB11 variant 25% vs 26% controls (Chen 2019); panel median 21 days (Karpen 2021); GEMINI hours (abstract: urgent 3.3 vs 4.0 days; routine genome slower, 6.1 vs 4.2 days); NHS R171 criteria; FDA/EMA IBAT label ages for PFIC (lesson slide 17 — labels not checked).
- Fawaz 2017 positions taken from the lessons (full text not accessible today) — D-2026-11-09-3; verify.
- Deferred: case block (reference card; no cases), BSEP genotype table (only BSEP3 vs BSEP1 line published), NBAS fever protocol (→ palf card), NPC1 case report.

### 04-14 · Block 4 synthesis (synced 2026-11-20)
- **Published 2026-11-20 (D-2026-11-20-1):** "Send the parents" — 25 of 53 (47%) JAG1-positive relatives failed clinical criteria (Kamath 2003, abstract verified); pitfall — JAG1 in 2/94 TOF and 2/50 pulmonic stenosis without ALGS (Bauer 2010, abstract verified) → test a related donor for the family variant (expert practice). Still not published: parental mosaicism 8.2% (Giannakudis 2001 — not found in Europe PMC), whole-gene deletion share, NOTCH2 cardiac 64% vs 92%, McElhinney 2002, related-donor guideline row (Squires 2014 full text pending).

### 05-01 · PFIC I: physiology of bile secretion (synced 2026-11-21)
- **Published 2026-11-21:** NR1H4 added to the low-GGT gene list; line "A normal ABCB11 gene does not prove BSEP is present: in NR1H4 (FXR) deficiency liver BSEP was undetectable (Gomez-Ospina 2016 — abstract verified, Europe PMC 26888176)". plan.json block 5 day 1 → ref_genetics.
- Not published: MYO5B "BSEP mislocalized" (Gonzales 2017 — abstract does not state it; check full text at chol_low_ggt build).
- Sorting by GGT + serum bile acids + itch, five GGT exceptions, panel vs exome (EASL 2024 reanalysis ≥ 3 y — already on card) → chol_low_ggt Inbox.

### 05-02 · PFIC II: FIC1 deficiency (ATP8B1) (synced 2026-11-22)
- **Published 2026-11-22:** "When the gene changes the plan" → item "ATP8B1, both copies (FIC1 deficiency)": number of truncating variants does not predict native liver survival (NLS at 10 y 67/41/59% by 0/1/2 truncating variants, NS; 44% at 18 y — van Wessel 2021, abstract verified Europe PMC 33666275); transplant resolves cholestasis, not the extrahepatic disease, + pre-transplant counseling line (Bull 2018, abstract verified Europe PMC 29761168). plan.json block 5 day 2 → ref_genetics. Not published (reviewer): "genotype does not set prognosis" in general — specific variants (p.I661T mild, p.G308V severe) do track severity.
- Not published: founder variants (p.G308V, p.D554N, p.I661T — Klomp 2004 TODO(verify)); heterozygous carriers and ICP (→ chol_low_ggt build).

### 05-08 · PFIC VIII: IBAT inhibitors in PFIC (synced 2026-11-28)
- **Genotype → IBAT response (slides 3, 12):** truncating ABCB11 (BSEP3) — no substrate; US labels: odevixibat "may not be effective", maralixibat "not recommended"; EU (maralixibat, Livmarli): BSEP3 "not expected to respond" (TODO(verify) wording in current labels — debt item 4). Consistent with the published Felzen 2023 line ("an IBAT inhibitor is unlikely to help") — no change needed.
- **Phase before predicting (slide 20 trap):** starting a drug without phasing leaves a child with two truncating alleles waiting months for a drug that cannot work → supports the existing "parents in the same request" point (→ publish at build of chol_low_ggt).

### 05-09 · PFIC IX: Surgery in PFIC (synced 2026-11-29)
- **Genotype before any diversion (slides 16, 20):** BSEP3 and one common + one truncating allele gain little from surgery (Felzen 2023: after diversion NLS at 10 y 27% BSEP1/3, 92% BSEP1/1, 14% BSEP3/3 — abstract; the published line gives NLS at age 10, consistent); published low-GGT line corrected 2026-11-29: "no surgery" → "no Kasai" (diversion is surgery); NAPPED FIC1: number of truncating variants does not predict outcome (van Wessel 2021 — already published) → no change needed. Supports "phase alleles before surgery" at build of chol_low_ggt.

### 05-14 · Block 5 synthesis (synced 2026-12-04)
- **First clinic letter (slide 19):** gene, phase (parents tested), variant class and NAPPED group (BSEP1–3); re-analyze old negative panels (EASL 2024: at least every 3 years — already published). → candidate line in "When the gene changes the plan" at the next ref_genetics touch (→ publish; not a safety change).
- **Cascade testing (slide 19):** parents and siblings; adult carriers (ABCB4, ABCB11) → ICP and LPAC risk, handover to adult care (→ publish with chol_older).
- **DGVS S3 2026 (AWMF 021-027bl; Z Gastroenterol 2026;64:795–851):** early NGS in suspected childhood genetic cholestasis; biopsy mostly unnecessary — ALIGNED with the published card; add to `guidelines` of ref_genetics when cited (guideline watch 2026-12-07).

### 06-02 · AATD II: phenotypes and genotypes (synced 2026-12-06)
Primary sources named in the lesson (Foil 2021, Sandhaus 2016 Alpha-1 Foundation, Fromme Gut 2022, Strnad Gut 2019) are not yet checked against the originals — check at card build (06-14).
- A1AT test reach: targeted S/Z PCR > 99% for S and Z only; panels add F, I, Mmalton, common nulls; SERPINA1 sequencing for discordance (misses large deletions unless sought); IEF misses nulls and Mmalton and shows donor protein after augmentation, plasma or transplant → publish (refine the existing "test it separately" row at aatd build).
- Nomenclature trap: HGVS p.Glu366Lys = legacy Glu342Lys (Z); p.Glu288Val = Glu264Val (S) — subtract 24 (signal peptide); match by rs number → pearl.
- After liver transplant the serum phenotype is the donor's; family cascade testing follows the recipient's DNA → publish.
- Family testing by DNA, not by level alone (Alpha-1 Foundation 2016).

### 06-07 · AATD VII: modifiers of phenotype (synced 2026-12-11)
- **No modifier genotyping in AATD outside research:** MAN1B1 (ERManI) rs4567 — one small unreplicated study (Pan 2009, 30 ZZ transplant recipients); MTMR12/FAM134A — one family (Tafaleng 2024); PNPLA3 I148M — null in 478 Pi*ZZ adults (Volkert 2024). EASL 2024 and the 2026 multi-society consensus do not recommend it. → row "What not to order" (expert consensus) → publish
- **Allele dose is the only established genetic modifier** (ZZ ≫ SZ > MZ, UK Biobank) and a Z allele modifies other liver disease (CF liver disease OR ~5.0 with a Z allele). → AATD row note
- **Sibling counselling:** severity concordant in under a third of affected Pi*ZZ sibships (Hinds 2006) — test every sibling, do not forecast from the first child. → pearl (with family testing)

### 06-11 · AATD XI: liver transplantation (synced 2026-12-15)
- **Living donor candidates are typed by genotype, not serum level** (an MZ adult with inflammation can have a normal level); in a Pi*ZZ child both parents carry Z — test parents' siblings and unrelated volunteers early (EASL 2024: MZ donor only in reserve, never a known ZZ liver). → pearl → publish (merges with the 06-02 "after LT phenotype = donor's" line)

### 06-12 · AATD XII: family and genetics (synced 2026-12-16)
- **Cascade testing in AATD:** test relatives for the alleles found in the index child — targeted S/Z genotyping by default; sequence SERPINA1 when level and genotype disagree, the index carries a rare allele, or a parent reads "MM" with a ZZ child (null allele: Z/null looks ZZ and M/null looks MM on isoelectric focusing). EASL 2024: genotype is definitive; test the family even when the level is normal. → row "Alpha-1 antitrypsin" (merges with item 6 of the ref_genetics backlog task) → publish
- **Carrier-screening panels may omit SERPINA1** (not in ACMG 2021 tables per the lesson — TODO(verify)): read the gene list before calling a panel negative. → pitfall → publish
- **Unexpected-parentage disclosure is agreed before the sample** (ERS 2017; lesson). → counselling line
