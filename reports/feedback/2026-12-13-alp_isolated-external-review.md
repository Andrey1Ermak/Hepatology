# Внешнее рецензирование ключа alp_isolated (Isolated ALP Elevation)

Принёс автор 2026-12-13 (разбор ИИ-ассистента OpenEvidence по статическому виду ключа). Задача — F-2026-12-13-2 в DECISIONS.md. Номера узлов («6e», «4c», «1a»…) — по версии ключа, которую видел рецензент (вероятно, нумерация шагов/ответов в `print/keys/alp_isolated.pdf`); сопоставить с id шагов в `Content/Keys/alp_isolated.json`.

Это мнение рецензента, а не источник: каждое число и утверждение проверять по первоисточнику (ссылки в конце) до публикации.

---

The card is well built and nearly all of its numbers match their sources, but one branch is clinically wrong (the PTH split in 6e/6f) and four routing steps can misdirect a child. Feedback is in three tiers: what to fix first, smaller content gaps, then wording and sourcing.

What checks out
Card claim	Verdict	References
THI: ALP ≥5× ULN in about 70%; normal within 4 months in 80%; about 20% take longer; occurs in older children and adults	Accurate; matches the 2013 systematic review (813 cases, 80 of them adults)	
[1]
THI: repeat in 3–4 months, no imaging	Consistent with published criteria; median normalization about 9–10 weeks	
[2-3]
"Often follows an infection"	Needs softening: the review found no causal link, and a 2023 cohort with prospectively recorded infections found no association	
[1, 4]
Vitamin D thresholds (<12 ng/mL deficient, 12–20 insufficient); X-ray confirms rickets	Accurate	
[5-6]
Rickets doses, calcium 500 mg/day, maintenance 400/600 IU	Accurate, though the consensus says "at least" 2000 IU, 500 mg and 600 IU	
[7-8]
Intestinal ALP after a fatty meal in blood groups O and B	Accurate	
[9-10]
GGT high in young infants, low through childhood	Accurate; values reach 6–7× the adult ULN in the first 6 months	
[11-12]
EDTA or oxalate tube lowers ALP	Accurate	
[13-14]
Hemolysis lowers ALP	True but small (−8.1% at heavy hemolysis); unlikely to explain a clearly low result	
[15]
"A normal X-ray does not exclude leukemia"	Supported; radiographs were abnormal in 1 of 16 leukemia patients with musculoskeletal symptoms	
[16]
Priority fixes
1. 6e/6f: the hypercalcemia split is wrong.

Hypercalcemia should suppress PTH, so a "normal" PTH is inappropriate and signals a PTH-dependent cause (primary hyperparathyroidism or familial hypocalciuric hypercalcemia). 
[17-18]

About 80% of patients with familial hypocalciuric hypercalcemia have a normal PTH, whereas in one series every patient with malignancy-related hypercalcemia had PTH below 20 pg/mL. 
[17]

Suggested rewrite: 6e "PTH suppressed → malignancy, immobilization, vitamin D or A excess, granulomatous disease"; 6f "PTH high or inappropriately normal → hyperparathyroidism or FHH; add urine calcium/creatinine". 
[17-19]

Urgency should follow the calcium level and symptoms, not PTH. 6f is "outpatient" at any calcium, yet published thresholds call for admission above 3.5 mmol/L with symptoms and treatment of symptomatic children at about 3 mmol/L. 
[20-21]

2. Step 5: the isoenzyme split misroutes classic THI.

THI raises both the bone and liver fractions, often with a fast-moving liver band. 
[2][22-23]

Branch 5a ("liver fraction → treat as liver") would therefore send a typical THI toddler down the liver pathway.

Add a branch: "bone and liver fractions both raised, well child, normal ALT and bilirubin → node 8".

3. Step 4: GGT is treated as more decisive than it is.

4e (normal GGT → bone): several childhood cholestatic disorders have normal or low GGT, including PFIC1, PFIC2, TJP2 deficiency and bile acid synthesis defects. 
[11][24]

4a and 4b catch most of these, so the residual gap is the anicteric child with pruritus or poor growth. A line such as "pruritus or poor growth → not bone until bile acids are checked" would close it; this safeguard is an inference, not a published rule, and bile acid synthesis defects have low serum bile acids. 
[25]

4c (raised GGT → liver): enzyme-inducing anticonvulsants raise GGT while raising ALP through bone, where ALP was elevated in 42% of children on long-term therapy. 
[9][26]

A raised GGT also does not exclude a coexisting bone source, which matters in the cholestatic child with rickets. 
[27]

4. 6h: low phosphate with normal vitamin D is not automatically hypophosphatemic rickets.

Calcium-deficiency rickets shows the same pattern: 25-OH D usually above 25–30 nmol/L, with phosphate low from secondary hyperparathyroidism. 
[28]

PTH and renal phosphate handling (TmP/GFR) separate the two; in X-linked hypophosphatemia PTH is only high-normal or mildly raised. 
[29]

Node 6 should also say that phosphate must be read against age-specific ranges: normal is 1.3–2.1 mmol/L in young children versus 0.7–1.3 in adults. 
[28]

5. Jaundice branches (1a, 1e, 3a): INR is tied to the wrong trigger.

1a requires a low ALP. In Wilsonian liver failure ALP is described as normal or markedly low, and the ALP-based screening approach works less well in children. 
[30-31]

Wording such as "low or unexpectedly normal ALP in a deeply jaundiced child" is safer.

Any sick, jaundiced child needs an INR now, whatever the ALP; pediatric acute liver failure is defined by INR above 1.5 with encephalopathy or above 2.0 without, and warrants urgent transplant-center referral. 
[32]

Branch 1e currently orders only fractionated bilirubin.

Node 3's "Repeat first" should explicitly not delay 3a–3c.

6. Low-ALP branch (2b, 3c, 3e): one cut-off and two safety lines.

Premature tooth loss is usually defined as before age 5; "by age 4" is narrower and matches only some national criteria. 
[13][33-34]

Add "stop vitamin B6 supplements 1 week before PLP". 
[13][33]

Add a harm warning: usual rickets regimens can provoke or worsen hypercalcemia in hypophosphatasia, and bisphosphonates are contraindicated. 
[13][20]

For 3c, add "check calcium": hypercalcemia or hyperphosphatemia was present in 44% of children presenting before 6 months. 
[35]

For 1c/3b, tell the emergency team that seizures in infantile hypophosphatasia are B6-responsive. 
[13]

Branch 2b depends on the lab reporting a pediatric lower limit. Labs that report adult ranges or no lower limit miss hypophosphatasia, so consider embedding lower limits (for example 156 U/L at 1–<10 years on CALIPER). 
[13][36-37]

Two low values against age- and sex-specific limits are recommended before work-up. 
[38]

The JAMA hypercalcemia algorithm and the 2019 X-linked hypophosphatemia consensus algorithm show the PTH-first logic that fixes 1 and 4 call for.

Smaller content points
Rickets note (6g). The statement "Munns excludes malabsorption and liver disease" could not be verified. Safer wording: "these doses are for nutritional rickets; malabsorption, liver disease or interacting drugs need specialist dosing". 
[8][39]

Bone-pain branches (1f, 6c).

Uric acid tended to be lower in children whose leukemia presented with bone pain, so a normal value is not reassuring. 
[40]

Among children with acute lymphoblastic leukemia and no circulating blasts, 12.2% had a completely normal blood count. 
[41]

Night pain is insensitive, reported in 21% of osteosarcoma and 19% of Ewing sarcoma. 
[42]

About 20% of pediatric bone sarcomas have a normal first X-ray, so persistent pain needs MRI. 
[43-44]

Add "no steroids until leukemia is excluded". 
[16][45]

Calcium emergencies (1d, 6b). "Emergency department now: calcium" is cryptic. Name the action (ionized calcium, magnesium, ECG monitoring) and add the infant with poor feeding or heart failure, since hypocalcemic cardiomyopathy is a recognized complication. 
[6][46]

Persistently low ALP (3f). The repeat-first approach is right: 95.4% of low values were transient in a cohort of 2,243 children. The cause list could add antiresorptives, vitamin C deficiency, cardiac surgery and massive transfusion. 
[13][38][47]

Persistent bone-source elevation (9b). Add anticonvulsants, benign familial hyperphosphatasemia (test first-degree relatives) and macro-ALP before referral. 
[26][48-49]

Scope. The card does not cover preterm infants, in whom ALP above 500–900 U/L with low phosphate indicates metabolic bone disease of prematurity. State the exclusion or add a branch. 
[50]

Reference ranges (step 2). ALP intervals are platform-dependent, and ALP was among the few analytes that failed CALIPER validation in a US population, so the "ALP × ULN" calculator should use the local lab's limit. 
[51-52]

Structure, wording and sourcing
Node 2 asks "Is it high for this child?" but has a low branch. "Is ALP normal for age and sex?" fits better.

Nodes 8 and 9 ask "First finding or repeat?", but 8a answers "Fits THI". Align the question and branch labels.

"THI" is expanded without "of infancy" and then said to occur in adults. The systematic review itself questions the "infancy" label, so "benign transient hyperphosphatasemia" is cleaner. 
[1]

1a needs a Coombs result that is rarely available at first contact. Phrase it clinically (pallor, dark urine, falling hemoglobin).

"(First contact)" in node 6 and "GGT equivocal" in 4d are undefined.

Source line.

Name the generic entries: "Systematic review 2013" is evidently Gualco et al., and "Registry 2019" appears to be Högler et al. 
[1][53]

"Study 2008" appears to be Korman et al., an adult cohort with 16 Wilson cases, which is worth flagging on a pediatric card. 
[54]

ACG 2017 offers no pediatric algorithm. 
[9]

A 2025 ESPGHAN Wilson document could not be identified. The pediatric position paper is from 2018 and the 2025 guideline is EASL-ERN, so confirm which is meant. 
[55-56]

References
1.
Transient Benign Hyperphophatasemia.
Journal of Pediatric Gastroenterology and Nutrition. 2013. Gualco G, Lava SA, Garzoni L, et al.
2.
Update on Benign Transient Hyperphosphatasemia.
Clinical Pediatrics. 2016. Chu AS, Rothschild JG.Case
3.
Benign transient hyperphosphatasemia in infants and children: a retrospective database study.
European Journal of Pediatrics. 2023. Shkalim Zemer V, Hoshen M, Levinsky Y, et al.
4.
Alkaline Phosphatase and Hyperphosphatasemia in Vitamin D Trial in Healthy Infants and Toddlers.
The Journal of Clinical Endocrinology and Metabolism. 2023. Pontán F, Hauta-Alus H, Valkama S, et al.
5.
Vitamin D–Deficient Rickets.
Pediatrics in Review. 2025. Kling ERE.
6.
Nutritional Rickets & Osteomalacia: A Practical Approach to Management.
The Indian Journal of Medical Research. 2020. Uday S, Högler W.Review
7.
Nutritional Rickets and Osteomalacia in the Twenty-first Century: Revised Concepts, Public Health, and Prevention Strategies.
Current Osteoporosis Reports. 2017. Uday S, Högler W.Review
8.
Rickets.
Pediatrics in Review. 2025. Narasimhan S, Lavik A, Auron M.Review
9.
ACG Clinical Guideline: Evaluation of Abnormal Liver Chemistries.
The American Journal of Gastroenterology. 2017. Kwo PY, Cohen SM, Lim JK.Guideline

10.
Serum Levels of Human Alkaline Phosphatase Isozymes in Relation to Blood Groups.
Clinica Chimica Acta; International Journal of Clinical Chemistry. 1991. Domar U, Hirano K, Stigbrand T.
11.
Guideline for the Evaluation of Cholestatic Jaundice in Infants: Joint Recommendations of the North American Society for Pediatric Gastroenterology, Hepatology, and Nutrition and the European Society for Pediatric Gastroenterology, Hepatology, and Nutrition.
Journal of Pediatric Gastroenterology and Nutrition. 2017. Fawaz R, Baumann U, Ekong U, et al.Guideline
12.
New percentiles of gamma-glutamyl transferase serum levels in infants and the role of breastfeeding.
BMC Pediatrics. 2026. Di Dato F, Delle Cave V, Carandente R, et al.Recent
13.
Hypophosphatasia — aetiology, nosology, pathogenesis, diagnosis and treatment.
Nature Reviews. Endocrinology. 2016. Whyte MP.Review
14.
Managing ethylenediaminetetraacetic acid (EDTA) interference in EDTA contaminated samples – selectivity in reporting analytes.
Annals of Clinical Biochemistry. 2023. Kalaria T, Ford C, Gama R.
15.
The influence of haemolysis in patient samples on biochemical tests analysed using Roche Cobas ® 8000 analyzer.
Annals of Clinical Biochemistry. 2026. Hung YE, Chiu YI, Shiesh SC, et al.Recent
16.
Rheumatic Symptoms in Childhood Leukaemia and Lymphoma-a Ten-Year Retrospective Study.
Pediatric Rheumatology Online Journal. 2012. Zombori L, Kovacs G, Csoka M, Derfalvi B.
17.
Hypercalcemia: A Review.
The Journal of the American Medical Association. 2022. Walker MD, Shane E.Review

18.
Severe Hypercalcemia and Vertebral Fractures in a 5-Year-Old Male.
Clinical Pediatrics. 2026. Whitman A, Paloian N.Recent
19.
Clinical Insights Into Hypercalcemia of Malignancy in Childhood.
Pediatric Blood & Cancer. 2026. Korkmaz HA.RecentReview
20.
The Parathyroid and Disorders of Calcium and Bone Metabolism.
Brook's Clinical Pediatric Endocrinology, 7th Edition. 2019. Jeremy Allgrove, Moira Cheung
21.
Electrolyte disorders related emergencies in children.
BMC Nephrology. 2024. Zieg J, Ghose S, Raina R.Review
22.
What Is the Cause of Benign Transient Hyperphosphatasemia? A Study of 35 Cases.
Clinical Chemistry. 1988. Crofton PM.
23.
Bone and Liver Alkaline Phosphatase Isoform Profile in Children With Benign Transient Hyperphosphatasemia at Early Age.
Clinical Chemistry and Laboratory Medicine. 2026. Atanasova D, Holmlund-Suila E, Bader W, et al.Recent
24.
Diagnosis and management of Alagille and progressive familial intrahepatic cholestasis.
Hepatology Communications. 2023. Cheng K, Rosenthal P.
25.
AASLD AST NASPGHAN Practice Guideline on pediatric liver transplantation: Candidate evaluation.
2026. Mercedes Martinez, Adebowale Adeyemi, Jaime Chu, et alGuideline
26.
Rickets Associated With Long-Term Anticonvulsant Therapy in a Pediatric Outpatient Population.
Pediatrics. 1975. Crosley CJ, Chee C, Berman PH.
27.
Origin of an Elevated Plasma Alkaline Phosphatase Activity in Non-Jaundiced Patients.
Annals of Clinical Biochemistry. 1978. Cleeve HJ.
28.
Rickets.
Nature Reviews. Disease Primers. 2017. Carpenter TO, Shaw NJ, Portale AA, et al.Review
29.
Clinical practice recommendations for the diagnosis and management of X-linked hypophosphataemia.
Nature Reviews. Nephrology. 2019. Haffner D, Emma F, Eastwood DM, et al.Review
30.
A Multidisciplinary Approach to the Diagnosis and Management of Wilson Disease: 2022 Practice Guidance on Wilson Disease From the American Association for the Study of Liver Diseases.
Hepatology. 2025. Schilsky ML, Roberts EA, Bronstein JM, et al.Guideline

31.
Current and Emerging Issues in Wilson’s Disease.
The New England Journal of Medicine. 2023. Roberts EA, Schilsky ML.Review

32.
Investigation and Management of Wilson's Disease: A Practical Guide From the British Association for the Study of the Liver.
The Lancet. Gastroenterology & Hepatology. 2022. Shribman S, Marjot T, Sharif A, et al.Review

33.
Hypophosphatasia.
GeneReviews® [Internet]. 2025. Dahir KM, Nunes ME
34.
Japanese nationwide dental survey of hypophosphatasia reveals novel oral manifestations.
Scientific Reports. 2025. Okawa R, Kadota T, Kurosaka H, et al.
35.
Clinical Profiles of Children With Hypophosphatasia Prior to Treatment With Enzyme Replacement Therapy: An Observational Analysis From the Global HPP Registry.
Hormone Research in Paediatrics. 2023. Martos-Moreno GÁ, Rockman-Greenberg C, Ozono K, et al.Observational
36.
Phosphate Metabolism in Neonates: Critical Considerations in the Perinatal Period.
NeoReviews. 2026. Hu PP, Tebben PJ.RecentReview
37.
Clinical Features of Low Serum Alkaline Phosphatase Levels in Children: A Retrospective Study.
Pediatrics International : Official Journal of the Japan Pediatric Society. 2025. Kurihara M, Tajima H, Ishii R, Matsumoto T, Migita M.
38.
Diagnosis, treatment, and follow-up of patients with hypophosphatasia.
Endocrine. 2025. Cárdenas-Aguilera JG, González-López V, Zarante-Bahamón AM, et al.Review
39.
Management of rickets: the new horizons for the pediatrician.
Journal of Health, Population, and Nutrition. 2025. Tonny RT, Roy RR, Jesmin T, Al Mamun A, Sultana N.Review
40.
Bone Pain as an Initial Symptom of Childhood Acute Lymphoblastic Leukemia: Association With Nearly Normal Hematologic Indexes.
The Journal of Pediatrics. 1990. Jonsson OG, Sartain P, Ducore JM, Buchanan GR.
41.
Characterisation of children and adolescents with acute lymphoblastic leukaemia who presented without peripheral blood blasts at diagnosis.
British Journal of Haematology. 2023. Mangum DS, Bishop JD, Zhou Y, et al.
42.
Initial Symptoms and Clinical Features in Osteosarcoma and Ewing Sarcoma.
The Journal of Bone and Joint Surgery. American Volume. 2000. Widhe B, Widhe T.
43.
Assessment of the Interval to Diagnosis in Pediatric Bone Sarcoma.
Pediatric Emergency Care. 2023. Kha ST, Sharma J, Kenney D, Daldrup-Link H, Steffner R.
44.
Pediatric Bone Sarcoma.
National Comprehensive Cancer Network. Updated 2026-10-01.Guideline
45.
Distinguishing acute lymphoblastic leukemia from juvenile idiopathic arthritis in children with musculoskeletal complaints: a retrospective cross-sectional study.
BMC Pediatrics. 2026. Mousavi Torshizi M, Bordbar R, Shahgholi E, Habibi A, Sadeghi P.Recent
46.
Fever and Seizure in an 11-month old Girl.
Pediatrics in Review. 2021. Ganta A, Nelson A, Singer-Granick C, Khokhar A.
47.
Evaluation of Low Alkaline Phosphatase Levels in Clinical Practice: Implications for Diagnosing Hypophosphatasia.
Calcified Tissue International. 2025. Buyukyilmaz G, Koca SB, Gören R, et al.
48.
Benign Familial Hyperphosphatasaemia as a Cause of Unexplained Increase in Plasma Alkaline Phosphatase Activity.
Journal of Clinical Pathology. 1993. Rosalki SB, Foo AY, Dooley JS.Review
49.
A Macro-Enzyme Cause of an Isolated Increase of Alkaline Phosphatase.
Clinica Chimica Acta; International Journal of Clinical Chemistry. 2015. Cervinski MA, Lee HK, Martin IW, Gavrilov DK.Case
50.
Metabolic Bone Disease of Prematurity.
NeoReviews. 2022. Lee B, De Beritto T.
51.
The Canadian Laboratory Initiative on Pediatric Reference Intervals: A CALIPER White Paper.
Critical Reviews in Clinical Laboratory Sciences. 2017. Adeli K, Higgins V, Trajcevski K, White-Al Habeeb N.Review
52.
Validating CALIPER Pediatric Reference Intervals in a U.S. Population Using Retrospective Outpatient Data and RefineR.
Clinica Chimica Acta; International Journal of Clinical Chemistry. 2026. Kodger J, Durant TJS, Yurtsever N, El-Khoury JM.RecentObservational
53.
Diagnostic delay is common among patients with hypophosphatasia: initial findings from a longitudinal, prospective, global registry.
BMC Musculoskeletal Disorders. 2019. Högler W, Langman C, Gomes da Silva H, et al.Observational
54.
Screening for Wilson Disease in Acute Liver Failure: A Comparison of Currently Available Diagnostic Tests.
Hepatology. 2008. Korman JD, Volenberg I, Balko J, et al.
55.
EASL-ERN Clinical Practice Guidelines on Wilson's Disease.
Journal of Hepatology. 2025. European Association for the Study of the Liver.
56.
Wilson's Disease in Children: A Position Paper by the Hepatology Committee of the European Society for Paediatric Gastroenterology, Hepatology and Nutrition.
Journal of Pediatric Gastroenterology and Nutrition. 2018. Socha P, Janczyk W, Dhawan A, et al.SR
