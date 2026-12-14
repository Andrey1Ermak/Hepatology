# Внешнее рецензирование ключа chol_0_3m (Cholestasis 0–3 Months)

Принёс автор 2026-12-13 (разбор ИИ-ассистента OpenEvidence по статическому виду ключа). Задача — F-2026-12-13-1 в DECISIONS.md. Номера узлов («1a», «3c», «4d»…) — по версии ключа, которую видел рецензент (вероятно, нумерация шагов/ответов в `print/keys/chol_0_3m.pdf`); сопоставить с id шагов в `Content/Keys/chol_0_3m.json`.

Это мнение рецензента, а не источник: каждое число и утверждение проверять по первоисточнику (ссылки в конце) до публикации.

---

The algorithm is clinically sound, with three substantive gaps: an incomplete liver failure node (1a), an INR recheck after vitamin K that comes too late, and missing doses in nodes marked "now". Its core principles match the NASPGHAN/ESPGHAN recommendations and the primary data: triage by the fastest clock, exclusion of biliary atresia in parallel instead of in series, and no delay of the cholangiogram for HIDA or genetics. 
[1]

Where it departs from AAP guidance

The American Academy of Pediatrics treats a direct or conjugated bilirubin ≥ 1 mg/dL at 2–4 weeks of life as grounds for urgent consultation with a pediatric gastroenterologist, ideally with the infant seen within 5 days. The algorithm's threshold (≥ 1.0 mg/dL) matches, but two nodes diverge. 
[2]

Node 3c (pigmented stools, bilirubin ≥ 1.0 mg/dL): the node says only "finish the parallel workup within one or two days". The AAP advises against ordering liver enzymes or ultrasound before the gastroenterology consultation, because normal results falsely reassure and delay referral. Add a same-day call to hepatology, as in 3a and 3b. 
[2]

Node 3d (below 1.0 mg/dL but above the lab range): at 2–4 weeks these infants are unlikely to have atresia, urgent consultation is not needed, and clinical monitoring is enough. In the first days of life the approach differs: consultation is considered when the level is already ≥ 1 mg/dL and rising. The line "early biliary atresia can look like this" should be tied to age. 
[2]

Direct and conjugated bilirubin are not interchangeable: a cut-off of ≥ 0.3 mg/dL has been used for conjugated bilirubin, and direct bilirubin reference ranges vary by laboratory. Each laboratory should derive its own reference range. 
[2-3]

A single elevation: more than 99% of such infants do not have atresia. A repeat measurement within a few days to 2 weeks greatly improves predictive value, and a rising level requires evaluation. The "bilirubin rising" logic in 3b and 8a is consistent with this. 
[3]

HIDA and cholangiogram: non-excretion of isotope is nonspecific, and the diagnosis is confirmed by intraoperative cholangiography. The algorithm reflects this correctly. 
[4]

What the data support

Bilirubin after Kasai: total bilirubin < 2 mg/dL within the first 3 months gave 2-year transplant-free survival of 86% versus 20%. In the Superina cohort, the risk of transplant or death was lower with successful drainage (HR 0.08). Nodes 5b–5d are correct. 
[5-6]

MMP-7 "against that lab's cut-off": the optimal cut-off depends on assay technology (52.8 versus 18.2 ng/mL). It also depends on age: in infants aged 0–30 days the cut-off is higher (28.1 ng/mL) and the negative predictive value is only 72.4%. The "low MMP-7 after the first month" qualifier in 4d is justified. 
[7-8]

HIDA: sensitivity 98.7%, specificity 70.4%; scintigraphy adds little to the routine evaluation. 
[1]

[Galactosemia](https://www.openevidence.com/rare-disease/galactosemia): stopping lactose on suspicion, before results, is standard. Soy-based or elemental formula is acceptable. 
[9-12]

Acyclovir before the PCR: HSV is a common and treatable cause of neonatal liver failure, and the absence of lesions in the infant or mother does not exclude it. 
[13]

What should be corrected

Node	Problem	Suggested edit	References
1a. Liver failure	No vitamin K, glucose, antibiotics or lactose withdrawal; the "INR high" criterion overlaps with 1f	Define as coagulopathy not corrected by vitamin K (the pediatric definition is INR > 2.0 without encephalopathy or > 1.5 with it; INR > 3 has been proposed for neonates). Add: parenteral vitamin K, glucose infusion, antibiotics, lactose-free feeding until galactosemia is excluded. Add to the workup: enterovirus PCR, urine succinylacetone, amino acids, acylcarnitines, lactate. State the GALD treatment: immunoglobulin and exchange transfusion	
[13-16]
1a, 1c. Acyclovir	"Dose per Red Book" slows action in the most urgent node	Write the dose in. Postmenstrual age ≥ 34 weeks: 20 mg/kg infused at a constant rate over 1 hour, every 8 hours for 21 days
[17]. Under 34 weeks: 20 mg/kg infused at a constant rate over 1 hour, every 12 hours for 21 days
[17]. Some labels still carry the older regimen of 10 mg/kg every 8 hours for 10 days from the vidarabine comparison trial; it should not be used, since mortality was lower with 20 mg/kg every 8 hours	
[17-18]
1b, 1f. Vitamin K	An INR recheck "the next day" is too late for a node whose outcome is a call to a transplant center	Recheck INR at 2–4 hours: no shortening points to another diagnosis. Dose for vitamin K deficiency bleeding in neonates: 1 mg given either subcutaneously or intramuscularly
[19]; IV only when unavoidable, not exceeding 1 mg per minute
[19]. With active bleeding or intracranial hemorrhage, add plasma or prothrombin complex concentrate	
[19-20]
4a. "90 days old or younger"	A single bucket implies the outcome is the same anywhere under 90 days	Show the gradient. Native liver survival at 5 years is higher with Kasai at ≤ 30 versus ≥ 31 days (RR 1.20), ≤ 60 versus ≥ 61 (RR 1.15), and ≤ 90 versus ≥ 91 (RR 1.25)	
[21]
5. After the Kasai	No position on adjuvant therapy	Add a line "steroids per center protocol; data conflict". START showed no statistically significant effect and the pooled placebo-controlled trials show no difference in jaundice clearance, while a single-center RCT in type 3 atresia found more infants jaundice-free at 6 months (54.1% versus 31.0%). Optional: bile acids ≤ 40 μmol/L at 6 months as a prognostic marker in infants with normalized bilirubin	
[22-25]
The acyclovir doses assume a neonate with suspected disseminated or CNS HSV and renal function normal for age; with renal conditions beyond the effect of prematurity, the label calls for caution, and disease that proves limited to skin, eye and mouth is treated for 14 days. During therapy, keep the infant well hydrated (crystal nephropathy) and check the neutrophil count twice weekly. 
[17]

For vitamin K in a coagulopathic infant, the subcutaneous or slow IV route is preferred (IM carries a hematoma risk), using a preservative-free product without benzyl alcohol. 
[19]

The forest plot from the Hoshino meta-analysis shows the advantage of Kasai within the first 30 days, which argues for stating a target age in node 4a and not only the 90-day boundary:

Figure 3. Kasai procedure at age ≤ 30 days vs. at age ≥ 31 days and native liver survival

[Age at surgery and native liver survival in biliary atresia: a systematic review and meta-analysis.](https://doi.org/10.1007/s00431-023-04925-1) Eur J Pediatr. June 1, 2023.
Less critical points

Biopsy before the cholangiogram: path 4a (straight to cholangiogram at high probability) is accepted practice in some centers but departs from NASPGHAN/ESPGHAN 2017, where biopsy remains the cornerstone of diagnosis in most cases. It should be labeled as a center decision. Biopsy is highly accurate, but early changes can overlap with non-atresia cholestasis, which the algorithm acknowledges in 4c. 
[1]

Urine reducing substances (nodes 1d, 2): the test is falsely negative in an infant who is not feeding, is vomiting, or is on IV fluids. Add that a negative result does not exclude galactosemia; red-cell GALT activity decides.

Surgical causes other than atresia: there is no branch for choledochal cyst, inspissated bile syndrome or spontaneous bile duct perforation; "porta hepatis cyst" appears only as a sign of atresia.

Critical sample in 1e: add insulin and growth hormone to cortisol, free T4 and TSH.

Congenital infections: only CMV and HSV are named; add syphilis serology.

Soy formula: not suitable for preterm infants, for whom elemental formula is preferred.

Source header: the text cites Shneider 2016, Superina 2011, Schreiber 2007, Braslavsky 2011 and ESPGHAN 2015, none of which appear in the header list; "AAP 2025" is a clinical report, not a guideline. 
[2]

References
1.
[Guideline for the Evaluation of Cholestatic Jaundice in Infants: Joint Recommendations of the North American Society for Pediatric Gastroenterology, Hepatology, and Nutrition and the European Society for Pediatric Gastroenterology, Hepatology, and Nutrition.](https://onlinelibrary.wiley.com/doi/10.1097/MPG.0000000000001334)
Journal of Pediatric Gastroenterology and Nutrition. 2017. Fawaz R, Baumann U, Ekong U, et al.Guideline
2.
[Guidance for the Primary Care Provider in Identifying Infants With Biliary Atresia by 2–4 Weeks of Life: Clinical Report.](https://doi.org/10.1542/peds.2024-070077)
Pediatrics. 2025. Harpavat S, Aucott SW, Karpen SJ, et al.Guideline

3.
[Clinical Practice Guideline Revision: Management of Hyperbilirubinemia in the Newborn Infant 35 or More Weeks of Gestation.](https://doi.org/10.1542/peds.2022-058859)
Pediatrics. 2022. Kemper AR, Newman TB, Slaughter JL, et al.Guideline

4.
[Newborn Screening for Biliary Atresia.](https://doi.org/10.1542/peds.2015-3570)
Pediatrics. 2015. Wang KS, Section on Surgery, Committee on Fetus and Newborn, Childhood Liver Disease Research Network.Guideline
5.
[Total Serum Bilirubin Within 3 Months of Hepatoportoenterostomy Predicts Short-Term Outcomes in Biliary Atresia.](https://pubmed.ncbi.nlm.nih.gov/26725209)
The Journal of Pediatrics. 2016. Shneider BL, Magee JC, Karpen SJ, et al.Observational
6.
[The Anatomic Pattern of Biliary Atresia Identified at Time of Kasai Hepatoportoenterostomy and Early Postoperative Clearance of Jaundice Are Significant Predictors of Transplant-Free Survival.](https://pubmed.ncbi.nlm.nih.gov/21869674)
Annals of Surgery. 2011. Superina R, Magee JC, Brandt ML, et al.
7.
[Diagnostic Accuracy of Serum Matrix Metalloproteinase-7 as a Biomarker of Biliary Atresia in a Large North American Cohort.](https://pubmed.ncbi.nlm.nih.gov/38446707)
Hepatology. 2024. Pandurangi S, Mourya R, Nalluri S, et al.
8.
[Serum Matrix Metalloproteinase-7 for Discriminating Biliary Atresia: A Diagnostic Accuracy and Validation Study.](https://pubmed.ncbi.nlm.nih.gov/38978022)
Journal of Translational Medicine. 2024. Jiang J, Dong R, Du M, et al.Observational
9.
[Newborn screening for galactosaemia.](https://www.cochranelibrary.com/cdsr/doi/10.1002/14651858.CD012272.pub3/full?utm_source=openevidence&utm_medium=referral)
Cochrane Database of Systematic Reviews. 2020. Rohollah Lak, Bahareh Yazdizadeh, Majid Davari, et al.SR
10.
[Congenital Galactosemia.](https://doi.org/10.1542/neo.18-4-e228)
NeoReviews. 2017. Nicole E.G. Grady, Dietra Millard
11.
[Classic Galactosemia and Clinical Variant Galactosemia.](https://www.ncbi.nlm.nih.gov/books/n/gene/galactosemia/)
GeneReviews® [Internet]. 2021. Berry GT
12.
[Newborn Screening: Current State, Challenges, Limitations, and Future Directions.](https://doi.org/10.1542/neo.26-12-083)
NeoReviews. 2025. Avades MJ, Kokhanov A.Review
13.
[North American Society for Pediatric Gastroenterology, Hepatology, and Nutrition Position Paper on the Diagnosis and Management of Pediatric Acute Liver Failure.](https://onlinelibrary.wiley.com/doi/10.1097/MPG.0000000000003268)
Journal of Pediatric Gastroenterology and Nutrition. 2022. Squires JE, Alonso EM, Ibrahim SH, et al.Guideline

14.
[AASLD AST NASPGHAN Practice Guideline on pediatric liver transplantation: Candidate evaluation.](https://www.ovid.com/jnls/hep/fulltext/10.1097/hep.0000000000001805~aasld-ast-naspghan-practice-guideline-on-pediatric-liver)
2026. Mercedes Martinez, Adebowale Adeyemi, Jaime Chu, et alGuideline
15.
[A 4-Month-Old With Jaundice, Lethargy, and Emesis.](https://doi.org/10.1542/peds.2023-065540)
Pediatrics. 2024. McCullagh K, Yeoh L, Holmes BM, et al.Case
16.
[Advances in Medical Management of Acute Liver Failure in Children: Promoting Native Liver Survival.](https://pubmed.ncbi.nlm.nih.gov/35931098)
The Lancet. Child & Adolescent Health. 2022. Deep A, Alexander EC, Bulut Y, et al.Review

17.
acyclovir. [FDA Drug Label.](https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=b1bb347d-74f4-4976-8450-a375a271718f)
Food and Drug Administration. Updated date: 2024-11-13.
18.
Acyclovir. [FDA Drug Label.](https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=babdbce2-5cbd-4943-bc38-9ebdd696a77a)
Food and Drug Administration. Updated date: 2024-04-11.
19.
PHYTONADIONE. [FDA Drug Label.](https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=98fa1675-8af1-42c5-bbab-8b3632d52a0f)
Food and Drug Administration. Updated date: 2023-12-15.
20.
Phytonadione. [FDA Drug Label.](https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=1add4de5-0f9c-453e-9dd5-abb8077b566a)
Food and Drug Administration. Updated date: 2024-07-12.
21.
[Age at surgery and native liver survival in biliary atresia: a systematic review and meta-analysis.](https://doi.org/10.1007/s00431-023-04925-1)
European Journal of Pediatrics. 2023. Hoshino E, Muto Y, Sakai K, et al.SR
22.
[Biliary atresia.](https://doi.org/10.1038/s41572-024-00533-x)
Nature Reviews. Disease Primers. 2024. Tam PKH, Wells RG, Tang CSM, et al.Review
23.
[Glucocorticosteroids for infants with biliary atresia following Kasai portoenterostomy.](https://www.cochranelibrary.com/cdsr/doi/10.1002/14651858.CD008735.pub3/full?utm_source=openevidence&utm_medium=referral)
Cochrane Database of Systematic Reviews. 2018. Athanasios Tyraskis, Christopher Parsons, Mark DavenportSR
24.
[Effect of Adjuvant Steroid Therapy in Type 3 Biliary Atresia: A Single-Center, Open-Label, Randomized Controlled Trial.](https://pubmed.ncbi.nlm.nih.gov/35170539)
Annals of Surgery. 2023. Lu X, Jiang J, Shen Z, et al.RCT
25.
[Serum Bile Acids as a New Prognostic Biomarker in Biliary Atresia Following Kasai Portoenterostomy.](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9936974/)
Hepatology. 2023. Harpavat S, Hawthorne K, Setchell KDR, et al.
