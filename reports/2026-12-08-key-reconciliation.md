# Сверка «было → стало»: раскатка ключа-определителя (F-2026-12-06-1), проход 2

2026-12-08. Карточки `alp_isolated` и `kasai_fever`. Старые пути (`Content/Pathways/alp_isolated.json`, `kasai_fever.json`) **не удалены**: флаг `FeatureFlags.showsDecisionKeys = false` возвращает их. Плашка Red flags пока на экране (D-2026-12-07-2); все её строки уже есть в ключе (таблицы ниже).

## Как проверялось
1. Скрипт сравнил каждую строку старого пути с текстом ключа. Ниже — все строки, которых нет в ключе дословно. Остальные строки перенесены без изменений: все пороги, дозы, сроки и действия.
2. `testDecisionKeyKeepsEveryPathwayLink`: ключ и путь ведут на одни и те же карточки и калькуляторы.
   - alp: alt_elevated, ggt_isolated, chol_0_3m (новая ссылка добавлена и в путь), c_uln, c_vitamins;
   - kasai: inr_prolonged, ref_imaging, chol_0_3m.
3. `testEveryDecisionKeyIsSoundAndOwned`: в ключах нет тупиков, циклов и недостижимых шагов.
4. Клиническое ревью, 2 круга (см. отчёт дня).

## alp_isolated

Порядок шагов:
- **Is the child sick? → Is it high for this child?**, дальше три ветки:
  - **Liver or bone? Check GGT** → (Equivocal GGT: ALP isoenzymes) → **Bone** → **Well child, ALP alone** → Under 5 (THI) / 5 years and older;
  - **ALP low for age**;
  - норма для возраста — конец ключа.

| Было (путь) | Стало (ключ) | Смысл и срочность |
|---|---|---|
| Номера шагов, «Go to step 2/3/4/5», «Not normal — go to step 5» | Номера ставит приложение, переходы задают сами ответы | Только навигация |
| Шаг 1: две строки (диапазон для возраста и пола + c_uln; жирная еда) и 3 исхода | Шаг «level»: заметки дословно, ответы «Within / Low / High» | Исход «Normal for age — no workup» окрашен dc, как «No further tests» в ggt |
| Шаг 2: «Direct bilirubin raised, or jaundice → Hepatology today: cholestasis workup» | То же + «Infant with pale stools: biliary atresia until proved otherwise — hepatology and surgery the same day», ссылка на Cholestasis 0–3 Months | **Усилено** по ревью: так написано в Red flags chol_0_3m. Та же правка внесена в путь |
| Шаг 2: «GGT equivocal → Ask the lab for ALP isoenzymes: liver fraction → treat as liver (Isolated GGT); bone fraction → step 3» | Исход «Ask the lab for ALP isoenzymes» → шаг «iso»: «Liver fraction» → Isolated GGT; «Bone fraction» → Bone; **новое** «Intestinal fraction → Repeat fasting» | Смысл тот же. Кишечная фракция взята из заметки шага 1 (ревью) |
| Шаг 2: «GGT normal → Bone (or other) source — go to step 3» | Исход «Bone (or other) source» → Bone | Без изменений |
| Шаг 3: 2 строки (что взять, что осмотреть) и 10 исходов | Шаг «bone»: заметки дословно. Исходы те же, отсортированы по срочности (floor → step → dc). Подсказка: «Take the top one, and act on every line that fits» | В «Night bone pain…» добавлено «A normal X-ray does not exclude leukemia» (строка Red flags) |
| Шаг 3: строки Munns 2016 (пороги 25-OH D, лечение) и c_vitamins | Заметки исхода «Low vitamin D, high PTH, or signs of rickets». Строка c_vitamins — жёлтая плашка | Дословно |
| Шаг 4: ветки «Under 5 years» / «5 years and older» | Вопрос «Age?», затем шаги «thi» и «older» (вопрос «First finding or repeat?») | Строки и исходы дословно. Ответы ветки 5+ переименованы, чтобы не пересекались: «First finding, growing well, exam normal» / «Still raised or rising on repeat» (ревью) |
| Шаг 5: строка про пробирку EDTA и 6 исходов | Шаг «low»: заметка — жёлтая плашка, исходы дословно | Без изменений (строка «Check zinc» совпадает, скрипт споткнулся об экранирование кавычек) |

### Red flags → ключ (alp_isolated)
| Строка Red flags | Где в ключе |
|---|---|
| Jaundice, pale stools or dark urine → fractionated bilirubin, hepatology today | sick → «Jaundice, pale stools or dark urine» (step) + младенец: атрезия, в тот же день |
| Fever with bone pain / refuses to bear weight → ED now | sick (floor); то же в bone |
| Night bone pain, limp, swelling, mass, weight loss → today: X-ray, CBC with smear; oncology; normal X-ray does not exclude leukemia | sick (step); то же в bone |
| Seizure, tetany, stridor with possible rickets → ED now, calcium | sick (floor); то же в bone |
| Sick, jaundiced, LOW ALP, Coombs-negative hemolysis → acute Wilson: INR now, call hepatology / transplant center now | sick (picu), первым; то же в low |
| — | sick: «Infant with a low ALP and seizures or breathing difficulty» → ED now (из шага 5 пути, поднято вверх) |

## kasai_fever

Порядок шагов: **Is the child sick? → Could this be cholangitis? (BARD) → First hour (+ выбор антибиотика) → Culture and response (72 h) → After the episode**.

| Было (путь) | Стало (ключ) | Смысл и срочность |
|---|---|---|
| Шаг 1 «Is the child septic?»: «Shock… → Resuscitate; … call the hepatology and surgical team now» | sick: тот же текст с префиксом «Sepsis —»; строка про люмбальную пункцию — жёлтая заметка исхода; затем → BARD → First hour | Добавлен переход в BARD (ревью): длительность курса зависит от того, «suspected» это или «confirmed» |
| «Bleeding → Check INR and give vitamin K; … call hepatology and GI now; then step 2» | sick: тот же исход без «then step 2»; переход в BARD задаёт ответ; ссылка на Prolonged INR | Без изменений |
| «Not septic → Go to step 2 — do not wait for a fever to start» | Красная заметка шага sick: «After a Kasai, any of fever, paler stools, new or deeper jaundice, or a rising bilirubin or GGT: think cholangitis — assess now. Do not wait for a fever to start.» Ответ «Not septic, not bleeding» → BARD | Строка Red flags 1 + «do not wait» дословно |
| Шаг 2: списки A (4 строки) и B (4 строки) | Две заметки «A · Clinical: …» и «B · Lab and imaging: …» | Все 8 признаков, дословно |
| Шаг 2: строка BARD Delphi 2022 | Голубая заметка, дословно | — |
| — | Жёлтая заметка «On oral prophylaxis: prophylaxis does not exclude cholangitis — treat it, with a different class» | Строка Red flags 4 |
| «2A + 2B…» → confirmed, admit 14–21 d; «1A + 1B» → suspected, admit 10–14 d | Дословно, затем → First hour | — |
| «Only A, or only B → **Same day**: blood culture, labs and ultrasound. BARD sets a very low threshold…» | «**Assess now**: blood culture, labs and ultrasound the same day. BARD sets a very low threshold…», затем → First hour | **Срочность поднята** до Red flags («assess now»), аудит 2026-12-05, D-2026-12-08-1 |
| «Fever with a clear other source…» | Дословно | — |
| Шаг 3 «First hour», 6 строк (ссылки ref_imaging, inr_prolonged) | Заметки шага first_hour дословно; «Start IV antibiotics; do not wait…» — жёлтая плашка | — |
| Шаг 4: «No society guideline sets the drug…» | Голубая заметка «Empiric antibiotics (expert opinion): no society guideline…» | Дословно |
| Шаг 4: ветки «Stable…» (3 строки) и «Septic» (2 строки) | Вопрос «Which empiric antibiotic?»: исходы — первая строка ветки, остальные строки — заметки (ceftriaxone — жёлтая) | Дословно |
| «Culture positive → Narrow to the isolate; keep the full duration» | То же + «Suspected with a positive blood culture counts as confirmed: 14–21 days» | По определению BARD, которое уже есть в пути (ревью) |
| «No better at 72 h → Repeat cultures…» (floor) | Дословно, первым в шаге «response», затем → After | — |
| Шаг 5: 2 строки и 3 исхода | Шаг «after»: заметки и исходы дословно; первым идёт исход «transplant center now» | Строка Red flags 5 |

### Red flags → ключ (kasai_fever)
| Строка Red flags | Где в ключе |
|---|---|
| Any of fever, paler stools, jaundice, rising bilirubin/GGT → think cholangitis, assess now; fever not required | sick, красная заметка; BARD «Only A or only B» → «Assess now» |
| Blood culture, low threshold for IV antibiotics and admission | BARD (исходы admit; «if in doubt, treat as suspected»); first_hour |
| Shock, lethargy, poor perfusion, apnea → resuscitate, culture, IV antibiotics now; INR, glucose; LP in an ill young infant | sick (picu) + заметка |
| Bleeding → INR, vitamin K; GI bleeding may be variceal | sick (floor) |
| On oral prophylaxis → treat, different class | BARD, жёлтая заметка; first_hour, заметка исхода |
| Recurrent episodes, multiple bile lakes, bilirubin not back down → transplant center | after (picu) |
