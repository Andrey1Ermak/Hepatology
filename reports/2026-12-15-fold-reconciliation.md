# Сверка 2026-12-15: First contact, Don't miss и Pearls → ключи ggt_isolated и inr_prolonged (F-2026-12-12-1…3)

Источник «было» — HepReferenceTests/FoldedSectionsFixture.swift. Таблица собрана скриптом по фикстуре и ключам; FoldedSectionsTests подтверждает, что каждый пункт и фрагмент на месте.

## ggt_isolated

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Repeat — confirm it is isolated** | repeat · orders |
| · GGT, ALT, AST, ALP | repeat · orders |
| · Total and direct bilirubin | repeat · orders |
| · CBC with platelets | repeat · orders |
| **If still raised and unexplained** | look · orders |
| · Abdominal ultrasound with Doppler | look · orders |
| · ANA, SMA, anti-LKM1 | look · orders; ibd · исход |
| · IgG | look · note dontmiss; look · orders; look · ответ; ibd · исход |
| · Fecal calprotectin | look · orders |

### Don't miss

| Было | Узел ключа |
|---|---|
| Primary or autoimmune sclerosing cholangitis — IBD may be silent | look · note dontmiss |
| Choledochal cyst or stones — ultrasound | look · note dontmiss |
| Autoimmune hepatitis — autoantibodies, IgG | look · note dontmiss |
| Alagille syndrome — murmur, face, vertebrae, eyes | look · note dontmiss |
| MDR3 deficiency (PFIC3, ABCB4) — the high-GGT PFIC: ducts patent on imaging, a big spleen is common; genetic panel including ABCB4 | look · note dontmiss |
| Cystic fibrosis liver disease | look · note dontmiss |
| Valproate toxicity — check ALT, INR and ammonia | cause · note dontmiss |
| Drug-induced liver injury — once ALT or bilirubin rise | cause · note dontmiss |

### Pearls & pitfalls

| Было (вид) | Узел ключа |
|---|---|
| GGT is high in young infants but lowest through childhood (1–10 years in CALIPER). A value "normal" for an adult can be raised in a toddler (lesson 01-01; CALIPER). (pitfall) | isolated · note pitfall |
| Well child on carbamazepine, phenytoin or phenobarbital with GGT alone up: likely enzyme induction. No workup unless GGT keeps rising or ALT or bilirubin rise (expert opinion). (pearl) | cause · ответ |
| Obese teen with "isolated" GGT: check ALT against 26 (boys) or 22 (girls) — if above, it is not isolated (AASLD 2025). (pitfall) | isolated · note pitfall |
| Every child with IBD: check GGT every 3–6 months. PSC is often found this way (van Rheenen 2025). (pearl) | ibd · note info |
| In IBD, GGT < 2 × ULN makes PSC unlikely enough to skip MRCP — but a rise lasting > 1 month still needs a cause workup, and GGT checks continue (Berhane 2025; van Rheenen 2025). (pearl) | ibd · note pearl |
| A normal ultrasound does not exclude sclerosing cholangitis. MRCP is the test (ACG 2017; van Rheenen 2025). (pitfall) | look · note pitfall |

## inr_prolonged

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Blood — before vitamin K** | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · PT/INR — repeat by clean venipuncture | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · aPTT, fibrinogen | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · CBC with platelets | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · Factors V, VII, VIII | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · PIVKA-II where available | sick → «Infant with jaundice or pale stools» · orders; real · orders; trial · note info |
| **Liver and context** | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · Total and direct (conjugated) bilirubin | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · ALT, AST, GGT, albumin | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · Glucose | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · Ammonia if drowsy or confused | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| · Blood culture if febrile or unwell | sick → «Infant with jaundice or pale stools» · orders; real · orders |
| **Treat and recheck** | trial · orders |
| · Vitamin K subcutaneous or IV, 1 mg (infant) to 10 mg (older teen) — not oral; confirm the infant dose with pharmacy | trial · orders |
| · Call hepatology today if INR > 1.5 or an infant | trial · orders |
| · INR the next day | trial · orders; trial · исход |

### Don't miss

| Было | Узел ключа |
|---|---|
| Late vitamin K deficiency bleeding — often the first sign of biliary atresia or α1-antitrypsin deficiency in a breastfed infant | corrected → «Infant» · note dontmiss |
| Acute liver failure — INR not corrected by vitamin K | failure · note dontmiss |
| Tyrosinemia type 1, galactosemia, GALD — INR out of proportion to the bilirubin in a young infant | sick → «Young infant: INR out of proportion to t» · note dontmiss |
| DIC from sepsis or shock — factors V and VIII both low | failure · note dontmiss |
| Cystic fibrosis or malabsorption on antibiotics — deficiency, not failure | corrected → «Cystic fibrosis, malabsorption, antibiot» · note dontmiss |
| Thrombosis despite a high INR — portal vein thrombosis in chronic liver disease | failure · note dontmiss |

### Pearls & pitfalls

| Было (вид) | Узел ключа |
|---|---|
| Give parenteral vitamin K before you call any INR synthetic failure. Recheck the next day. (pearl) | trial · note pearl |
| For a prolonged INR, give vitamin K subcutaneously or IV, not by mouth (lesson 01-03; NASPGHAN 2022). (pitfall) | trial · note pitfall |
| Factor V is the hepatocyte's readout: low factor V means failure; normal factor V with low factor VII means vitamin K. (pearl) | failure · note pearl |
| PIVKA-II stays high for days after vitamin K — it can still prove deficiency once the INR has corrected. (pearl) | corrected · note pearl |
| A normal INR does not mean adequate vitamin K for bone (Mouzaki 2019). (pitfall) | corrected → «Known cholestasis» · note pitfall |
| Plasma before a procedure treats the INR, not the patient: it rarely normalizes the number and adds volume (Youssef 2003; Rassi 2020). The INR did not predict procedural bleeding (Intagliata 2023). (pitfall) | failure · note pitfall |
| In cholestasis, recheck the INR before any procedure — especially during a cholangitis admission. (pearl) | corrected → «Known cholestasis» · note pearl |
| A high INR is not protection from clotting and not, on its own, a reason to withhold thromboprophylaxis. (pitfall) | failure · note pitfall |
| Newborns start with about half the adult vitamin K-dependent factors. Read a neonatal INR against neonatal ranges (Andrew 1987). (pearl) | sick → «Infant with jaundice or pale stools» · note info; real · note info |
| In biliary atresia the INR often stays normal long after the child stops growing. A normal INR is not a reason to delay transplant referral. (pitfall) | corrected → «Known cholestasis» · note pitfall |
| A near-normal INR keeps PELD low in cholestatic disease, so the score understates risk. (pitfall) | corrected → «Known cholestasis» · note pitfall |
| Alagille syndrome bleeds with a normal INR: 38 of 174 children (22%) had a major bleed without liver failure, with normal median platelets and prothrombin time (Lykavieris 2003). (pitfall) | sick · note pitfall |
| Alagille syndrome and a head injury with headache, vomiting or drowsiness: emergency head imaging and IV vitamin K, whatever the INR (expert opinion; Ayoub 2023). (pitfall) | sick · note pitfall |

