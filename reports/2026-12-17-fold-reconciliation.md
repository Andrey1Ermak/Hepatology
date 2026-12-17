# Сверка 2026-12-17: First contact, Don't miss и Pearls → ключ neo_jaundice (F-2026-12-12-1…3)

Источник «было» — HepReferenceTests/FoldedSectionsFixture.swift (запись neo_jaundice). Таблица собрана скриптом по фикстуре и ключу; FoldedSectionsTests подтверждает, что каждый пункт и фрагмент на месте.

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Every infant still jaundiced at 2 weeks** | late_fraction · orders |
| · Total and direct (or conjugated) bilirubin — note the method and the lab's upper limit | late_fraction · orders |
| · Stool and urine color — look at a diaper yourself | late_fraction · orders |
| · Weight, feeding, newborn screen result | late_fraction · orders |
| **Direct or conjugated ≥ 1.0 mg/dL, or pale stool — today** | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| · Urinalysis, urine culture and urine reducing substances — febrile or not | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| · INR — if prolonged, parenteral vitamin K and recheck INR; ask whether vitamin K was given at birth | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| · ALT, AST, GGT, ALP, albumin, glucose, CBC | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| · Newborn screen result; TSH and free T4 (a TSH-only screen misses central hypothyroidism) | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| · Blood culture if febrile or ill | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| · Abdominal ultrasound, ideally fasting — scan non-fasting if hypoglycemic or hypopituitarism is possible; it must not delay the call to pediatric GI or hepatology | early_stool · исход «Pale, clay-colored or white st…» · orders; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders; late_fraction · исход «Pale, clay-colored or white st…» · orders; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · orders |
| **Unconjugated and prolonged** | late_unconj · orders |
| · TSH and free T4 | late_unconj · orders |
| · CBC with reticulocytes, blood film, DAT; blood groups of mother and infant | late_unconj · orders |
| · Glucose-6-phosphate dehydrogenase (G6PD) activity if hemolysis or at-risk ancestry | late_unconj · orders |

### Don't miss

| Было | Узел ключа |
|---|---|
| Biliary atresia — conjugated bilirubin is high from the first days; stools may still look pigmented early | early_direct · note dontmiss; late_direct · note dontmiss |
| Sepsis or urinary tract infection in a jaundiced infant — culture the urine | early_sick · note dontmiss; late_sick · note dontmiss |
| Galactosemia — vomiting on milk feeds, E. coli sepsis, cataracts; the newborn screen can be late or missing | early_sick · note dontmiss; late_sick · note dontmiss |
| Congenital hypothyroidism — check the newborn screen, TSH and free T4 | late_unconj · note dontmiss |
| Hypopituitarism — hypoglycemia, micropenis, midline defects, roving eyes | early_stool · исход «Pale, clay-colored or white st…» · note dontmiss; early_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · note dontmiss; late_fraction · исход «Pale, clay-colored or white st…» · note dontmiss; late_direct · исход «Direct or conjugated ≥ 1.0 mg/…» · note dontmiss |
| Vitamin K deficiency bleeding in a cholestatic, breastfed infant | early_sick · note dontmiss; late_sick · note dontmiss |
| Hemolysis behind early or fast-rising jaundice — G6PD deficiency, immune hemolysis | early_unconj · note dontmiss; late_unconj · note dontmiss |
| A raised direct value hidden by a large total, a falling total or a hemolyzed sample | early_direct · note dontmiss; late_direct · note dontmiss |

### Pearls & pitfalls

| Было | Вид | Узел ключа |
|---|---|---|
| "Breastfed — recheck in two weeks." Breast-milk jaundice is unconjugated. Fractionate first; a thriving breastfed infant can have biliary atresia. | pitfall | late_fraction · note pitfall |
| Never divide. A direct bilirubin of 1.4 mg/dL on a total of 12 is a ratio of 0.12 — and still cholestasis. | pitfall | early_direct · note pitfall; late_direct · note pitfall |
| A falling total can hide a rising direct value. Follow the direct or conjugated number, not the total. | pitfall | early_direct · note pitfall; late_direct · note pitfall |
| Direct runs higher than conjugated (newborn 99th centile 2.1 vs 0.5 mg/dL, Davis 2011). Repeat with the same method, and compare like with like. | pearl | late_direct · note pearl |
| Lesson 02-01 calls a day-2 direct value of 1.1–1.2 mg/dL borderline, because direct runs higher than conjugated. The app still calls at ≥ 1.0 mg/dL: mean direct bilirubin was 1.4 mg/dL at 24–48 hours in atresia (Harpavat 2011), and a call costs less than a missed week. | pearl | early_direct · note pearl |
| A hemolyzed sample lowers the measured direct bilirubin. Redraw rather than reassure. | pitfall | early_direct · note pitfall; late_direct · note pitfall |
| A newborn direct value above the lab range is a signal, not a footnote. Repeat it within days and by the 2-week visit, and ask about the stools. A rising value needs a workup (AAP 2022). | pearl | early_direct · note pearl |
| "Stools look yellow" from parents is not enough. Look at a diaper yourself; pallor can be intermittent and early atresia stools can be pigmented. | pitfall | early_stool · note pitfall; late_fraction · note pitfall |
| Delta bilirubin shares albumin's half-life of about 3 weeks, so a direct value falls slowly after recovery. Judge by the conjugated value and the stool color (lesson 01-02). | pearl | late_direct · note pearl |

### Что изменилось в тексте ключа

- early_stool: простая заметка «Parents often call pale stools "yellow"» заменена ловушкой «"Stools look yellow" from parents is not enough…» + «Ask about stool and urine color at every visit».
- early_direct: warn «Read the number itself. Never divide…» → pitfall «Never divide… — and still cholestasis. The 20% rule misses biliary atresia.»
- late_direct: warn «Read the direct… never the ratio. A hemolyzed sample…» → две ловушки (never divide; hemolyzed sample).
- late_fraction: заметка «Look at the stool yourself, and use a stool color card…» → ловушка про «yellow» + «Use a stool color card».
- early_unconj, ответ «Hemolysis…»: был переход без срочности на unconj_bili → «Neonatal team today» с назначениями и ссылкой (долг neo_jaundice п. 4).
- Блоки workup, Don't miss, pearls удалены из карточки; Red flags и age_switch остаются замороженным откатом.
- После ревью: early_direct — заметка «Days 1–3» слита с жемчужиной урока 02-01; на исходах «энцефалопатия» (early_sick, late_sick) — ловушка AAP 2022 «не вычитать прямой; > 50 % — звать эксперта»; early_unconj — заметка о неонатальном скрининге; исход late_unconj «Work up the cause…» получил kind step.
