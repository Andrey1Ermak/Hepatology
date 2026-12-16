# Сверка 2026-12-16: First contact, Don't miss и Pearls → ключ unconj_bili (F-2026-12-12-1…3)

Источник «было» — HepReferenceTests/FoldedSectionsFixture.swift. Таблица собрана скриптом по фикстуре и ключу; FoldedSectionsTests подтверждает, что каждый пункт и фрагмент на месте.

## unconj_bili

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Bilirubin — know the method** | infant_conj · orders; child_conj · orders |
| · Total and direct (or conjugated) bilirubin — non-hemolyzed sample | infant_conj · orders; child_conj · orders |
| · ALT, AST, GGT, ALP, albumin | infant_conj · orders; child_conj · orders |
| **Hemolysis** | infant_hemolysis · note dontmiss; infant_hemolysis · orders; infant_hemolysis · ответ; child_sick · ответ; child_hemolysis · note dontmiss; child_hemolysis · orders |
| · CBC with reticulocyte count and blood film | infant_hemolysis · orders; child_hemolysis · orders |
| · LDH, haptoglobin | infant_hemolysis · orders; child_hemolysis · orders |
| · Direct antiglobulin test (DAT); infant: blood group of mother and infant | infant_hemolysis · orders |
| · Glucose-6-phosphate dehydrogenase (G6PD) activity | infant_hemolysis · orders; child_hemolysis · orders |
| **Infant** | infant_screen · orders |
| · Newborn screen result (hypothyroidism, galactosemia, tyrosinemia) | infant_screen · orders |
| · Thyroid-stimulating hormone (TSH), free T4 | infant_screen · orders |
| · Weight trajectory and stool color — look yourself | infant_screen · orders |
| **Only if above the Gilbert range or jaundiced since infancy** | child_repeat · исход «Above the Gilbert range: persi…» · orders |
| · UGT1A1 sequencing — via hepatology | infant_well · исход «Formula-fed, or still jaundice…» · orders; child_repeat · исход «Above the Gilbert range: persi…» · orders |

### Don't miss

| Было | Узел ключа |
|---|---|
| Conjugated hyperbilirubinemia hidden by a large total — read the direct value, never the ratio | child_conj · note dontmiss |
| Crigler–Najjar type I — bilirubin rises ~4 mg/dL a day from birth; kernicterus in the first weeks | infant_sick · note dontmiss |
| Hemolysis — G6PD deficiency, hereditary spherocytosis, immune hemolysis | infant_hemolysis · note dontmiss; child_hemolysis · note dontmiss |
| Pigment gallstones in chronic hemolysis — right upper quadrant pain or fever | child_hemolysis · note dontmiss |
| Congenital hypothyroidism in a jaundiced infant | infant_screen · note dontmiss |
| Sepsis in a lethargic, jaundiced infant | infant_sick · note dontmiss |
| Acute Wilson disease — Coombs-negative hemolysis with jaundice and low ALP | child_sick · note dontmiss; child_hemolysis · note dontmiss |
| Low albumin or displacing drugs (ceftriaxone, sulfonamides) — free bilirubin rises while the total looks unchanged | infant_sick · note dontmiss; child_sick · note dontmiss; child_drugs · note dontmiss |

### Pearls & pitfalls

| Было (вид) | Узел ключа |
|---|---|
| Never use the "direct > 20% of total" rule. In 79% of newborns with biliary atresia, direct bilirubin was ≤ 20% of the total (Harpavat 2011, lesson 01-02). (pitfall) | infant_conj · note pitfall |
| When comparing total bilirubin with the phototherapy or exchange thresholds, do not subtract the direct value. Direct or conjugated above 50% of the total in severe jaundice: call an expert (AAP 2022). (pitfall) | infant_sick · note pitfall |
| A hemolyzed sample lowers the measured direct bilirubin and can hide cholestasis. Redraw. (pitfall) | infant_conj · note pitfall; child_conj · note pitfall |
| Fasting, fever, exercise or illness can double a Gilbert bilirubin. Label nothing until a repeat when the child is well and fed. (pearl) | child_drugs · note plain; child_drugs · note pearl |
| Gilbert needs no genetic test. Reassure, stop testing, and record it: UGT1A1*28/*28 calls for a lower irinotecan starting dose, and atazanavir causes visible jaundice, most in *28/*28. (pearl) | child_repeat · note pearl |
| The standard Gilbert test counts TA repeats. It misses *6 (p.G71R), the common variant in East Asian children — ask for sequencing. (pitfall) | child_repeat · note pitfall |
| G6PD deficiency alone or a Gilbert-type promoter alone did not raise neonatal jaundice; together they did: 31.6% with one variant allele and 50% with two, versus 9.7% with the normal promoter (Kaplan 1997). (pearl) | infant_hemolysis · note pearl |
| Phenobarbital lowers bilirubin by more than 30% in Crigler–Najjar type II, not in type I (lesson 01-02). Use it only under hepatology. (pearl) | infant_well · note pearl; child_repeat · note pearl |
| In Crigler–Najjar type I, phototherapy fails in adolescence, not infancy, as the body outgrows the light (Strauss 2020). Plan transplant early. (pitfall) | child_sick · note pitfall |

### Заметки ключа, изменённые при переносе

| Было в ключе | Стало |
|---|---|
| infant_hemolysis · note «CBC with reticulocytes, blood film, DAT, blood group of mother and infant, G6PD activity (First contact).» | Удалена: те же анализы (и LDH, haptoglobin) — в orders «Hemolysis» этого шага |
| child_hemolysis · note «CBC with reticulocytes, blood film, LDH, haptoglobin, DAT; G6PD activity (First contact).» | Удалена: те же анализы — в orders «Hemolysis» |
| infant_conj · warn «Never divide. Read the direct or conjugated value itself — the 20% rule misses biliary atresia.» | Слита в pitfall «Never use the "direct > 20% of total" rule … (Harpavat 2011, lesson 01-02). Read the direct or conjugated value itself.» (видна всегда) |
| infant_conj, child_conj · note «Hemolyzed sample? It lowers the measured direct bilirubin. Redraw rather than reassure.» | pitfall «A hemolyzed sample lowers the measured direct bilirubin and can hide cholestasis. Redraw rather than reassure.» |
| infant_hemolysis · info «G6PD deficiency plus a Gilbert-type UGT1A1 variant raises the risk of severe jaundice (Kaplan 1997).» | Заменена жемчужиной с числами Kaplan 1997 (тот же факт, полнее) |
| child_hemolysis · warn «Chronic hemolysis with right upper quadrant pain or fever: think pigment gallstones — ultrasound.» | dontmiss «Pigment gallstones in chronic hemolysis — right upper quadrant pain or fever: ultrasound.» |

| child_hemolysis · исход «Anemia…» | + «DAT negative or low ALP: think acute Wilson disease — INR now; call hepatology today. INR prolonged or any encephalopathy: call hepatology / transplant center now» (ревью) |
| child_repeat · pitfall TA repeats | Начинается с условия «If UGT1A1 testing is needed (above the Gilbert range or jaundiced since infancy):» — не противоречит «Gilbert needs no genetic test» |
| infant_well · исход «Formula-fed…» · orders | Группа UGT1A1 подписана «If Crigler–Najjar type II is suspected» (дословная подпись — на child_repeat) |
| child_hemolysis · orders | Пункт DAT без «infant: blood group…» (дословный пункт — на infant_hemolysis) |

Старые `note` Red flags и `age_switch` + pathways в JSON карточки не тронуты (замороженный откат, D-2026-12-12-1).
