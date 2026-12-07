# Сверка «было → стало»: раскатка ключа-определителя (F-2026-12-06-1), проход 1

2026-12-07. Карточки `ggt_isolated` и `inr_prolonged`. Старые пути (`Content/Pathways/ggt_isolated.json`, `inr_prolonged.json`) **не удалены**: они лежат рядом, проверяются тестами, и флаг `FeatureFlags.showsDecisionKeys = false` возвращает их. Плашка Red flags на экране пока остаётся (D-2026-12-07-2); её строки уже перенесены в ключ, таблица ниже.

## Как проверялось

1. Скрипт сравнил каждую строку старого пути с текстом ключа. Каждая строка, которой нет в ключе дословно, приведена ниже. Остальные строки (все пороги, дозы, сроки, действия) перенесены дословно.
2. Тест `testDecisionKeyKeepsEveryPathwayLink`: ключ ведёт на те же карточки и калькуляторы, что и путь (ggt: alt_elevated, c_uln; inr: chol_0_3m, c_vitk_inr).
3. Тест `testEveryDecisionKeyIsSoundAndOwned`: нет тупиков, циклов и недостижимых шагов.
4. Клиническое ревью в три круга (см. отчёт дня).

## ggt_isolated

Порядок шагов: **Is the child sick? → Is it really isolated? → Is there a known cause? → Unexplained: repeat once → Still raised: look for the cause**; ветка **Child with IBD** открывается из «known cause».

| Было (путь) | Стало (ключ) | Смысл/срочность |
|---|---|---|
| Номера «1 · …»…«4 · …», «Go to step 2/3/4» | Номера ставит приложение; переходы — сами ответы | Навигация |
| Шаг 1: «Direct bilirubin raised, jaundice, pale stools or itch» → «Hepatology today: cholestasis workup» | Шаг «sick»: «Direct bilirubin raised, jaundice, pale stools, dark urine or itch» → «Not isolated — hepatology today: fractionated bilirubin, cholestasis workup» | **Добавлены** тёмная моча и фракционированный билирубин (Red flags, строка 1; аудит P). Срок «today» без изменений |
| Шаг 1: «Large spleen or low platelets, no bleeding» → «Hepatology within days: possible portal hypertension or advanced liver disease» | То же + «Not isolated —» (Red flags) | Без изменений срока |
| Шаг 1: лихорадка с желтухой/болью → ED now; кровотечение → ED now | Шаг «sick», дословно, первыми (самое срочное сверху) | Без изменений |
| Шаг 2: «Valproate, drowsy or confused» → «Emergency department now: ammonia, ALT, INR, glucose» | Шаг «sick»: «On valproate and drowsy or confused» → тот же исход | Флаг «now» поднят в первый шаг, чтобы его нельзя было пропустить |
| Шаг 2: «Fever, rash or lymph nodes in the first months of a new drug» → «Same day: think DRESS…» | Шаг «sick»: «…of a new drug, such as an antiepileptic» → тот же исход | Поднят в первый шаг; противоэпилептические препараты названы (Red flags, строка 5) |
| — | Шаг «sick»: «Bloody diarrhea, weight loss or poor growth» → «Think IBD: fecal calprotectin, pediatric GI this week», затем → «Is it really isolated?» | **Новое:** единственная строка UNIQUE аудита Red flags; срок «this week» сохранён |
| «ALT also raised» / «GGT alone» | Вопрос «ALT on the same panel?»: «ALT also raised» → Elevated Transaminases; «ALT and bilirubin normal — GGT alone» → known cause | Без изменений |
| Строки определения изолированной ГГТ и норм по возрасту | Заметки шага «Is it really isolated?» (норма по возрасту — голубая плашка) | Дословно |
| Шаг 2, остальные 8 исходов | Шаг «Is there a known cause?», дословно, тот же порядок | Без изменений |
| Шаг 3: строка «Repeat once … within 3 months», исход «Normal on repeat → No further tests», затем строки «Still raised…», «Examine for Alagille…» и 5 исходов | Шаг «Unexplained: repeat once» (повтор → нормально / всё ещё повышена), затем шаг «Still raised: look for the cause» с теми же строками и 5 исходами | Без изменений |
| Шаг 4: 4 строки/исхода про ВЗК | Шаг «Child with IBD», дословно; ULN 50 U/L — голубая плашка | Без изменений |

### Red flags → ключ

| Строка Red flags | Где в ключе |
|---|---|
| Jaundice, pale stools, dark urine or itch → fractionated bilirubin, hepatology today | sick → «Direct bilirubin raised, jaundice, pale stools, dark urine or itch» (step) |
| Vomiting blood, black stools, active bleeding → ED now | sick (floor) |
| Fever with jaundice or RUQ pain → ED now, cultures, ultrasound | sick (floor) |
| Fever or rash after a new antiepileptic → DRESS/DILI same day | sick → «…of a new drug, such as an antiepileptic» (step) |
| Bloody diarrhea, weight loss, poor growth → calprotectin, GI this week | sick (dc, «this week») → дальше по ключу |
| Large spleen or low platelets → hepatology within days | sick (dc) |

## inr_prolonged

**Структурное изменение по аудиту Red flags:** шаги «Is the INR real?» и «Is the child sick?» поменялись местами. Раньше кровоточащий ребёнок формально сначала шёл на повторный забор.

| Было (путь) | Стало (ключ) | Смысл/срочность |
|---|---|---|
| «1 · Is the INR real?», «2 · Is the child sick?» | «Is the child sick?» первым, затем «Is the INR real?» | По аудиту (F-2026-12-04-5) |
| Кровотечение → «Emergency department / PICU now: IV vitamin K; urgent head imaging…; PCC or plasma…» | «Emergency department / PICU now — think vitamin K deficiency bleeding: IV vitamin K at once; … Also now: ill newborn → IV acyclovir and antibiotics; encephalopathy, hypoglycemia or ALT in the thousands → call hepatology / transplant center» | **Добавлены** «think VKDB», «at once» (Red flags) и параллельные действия (клиническое ревью, blocking) |
| «Encephalopathy, hypoglycemia, jaundice with ALT in the thousands» | «…, or jaundice with ALT in the thousands» + заметка «Do not give plasma to correct the INR — only for bleeding or an invasive procedure (NASPGHAN 2022)» | Исход дословно; заметка добавлена (ревью) |
| «Sepsis or shock…» → «Think DIC: PICU; treat the cause» | Тот же исход + красная заметка «INR not corrected by parenteral vitamin K — ≥ 2.0, or ≥ 1.5 with encephalopathy: also call hepatology / transplant center now» | Добавлено по ревью |
| — | sick: «Parenteral vitamin K already given, INR still ≥ 2.0, or ≥ 1.5 with encephalopathy» → «Meets the PALF coagulopathy criterion: call hepatology / transplant center now» | **Новое:** Red flags, строка 4. В пути критерий был доступен только после повторного МНО на следующий день |
| — | sick: «Infant with jaundice or pale stools» → «Cholestasis until proven otherwise: parenteral vitamin K and fractionated bilirubin today; call hepatology» + карточка Cholestasis 0–3 Months → затем «Vitamin K trial» | **Новое:** Red flags, строка 8 (аудит P: связка «желтуха + МНО = холестаз» и срок «today» до пробы с витамином K) |
| «Repeat INR normal» → «No further workup…»; «Prolonged on repeat» → шаг 2 | Шаг «Is the INR real?», вопрос «Repeat INR by clean venipuncture — today?»: «Normal on repeat, no vitamin K given» → тот же исход; «Vitamin K already given, INR now normal» → «INR corrected: deficiency»; «Prolonged on repeat» → «Vitamin K trial» | **Добавлено** (ревью): нормальный МНО после витамина K — это дефицит, а не артефакт, и младенец доходит до исхода «biliary atresia» |
| — | Жёлтая заметка шага «real»: «INR > 1.5 in a well child: redraw today by clean venipuncture, with factors V, VII, VIII and fibrinogen; call hepatology today. Give parenteral vitamin K after that draw — the response is the test.» | Red flags, строка 9; срок «today» |
| 4 строки шага 1 (нормы новорождённых, забор, разные лаборатории, варфарин) | Заметки шага «Is the INR real?» дословно (нормы — голубая, варфарин — жёлтая плашка) | Без изменений |
| Шаг 3 «Vitamin K trial», 4 строки | Заметки шага «Vitamin K trial»; строка про дозу обновлена по NASPGHAN 2022 (D-2026-12-07-3); «INR > 1.5, or any infant…» — жёлтая плашка | Доза: «1–10 mg (Mouzaki 2019)» → «from 1 mg in infants to 10 mg in older teens, by age and weight (NASPGHAN 2022; Mouzaki 2019)»; путь «subcutaneously or IV», предупреждение в рамке. Диапазон тот же |
| Шаг 4, ветки «INR normal for age» / «Still prolonged» | Вопрос «INR the next day?»: «Normal for age» → «INR corrected: deficiency» (4 исхода дословно); «Still prolonged» → «Still prolonged: read the factors» (4 исхода дословно) | Цвет ветки «sev» больше не красит мягкий исход < 2,0 (закрывает п. 4 задачи «inr_prolonged — доработки») |
| Шаг 5, таблица факторов (5 строк × 3 столбца) | Три заметки шага «read the factors»: «Vitamin K deficiency: …», «Liver failure: …», «DIC: …» — все 15 ячеек; строка «Order factors V, VII and VIII together…» дословно | Таблица стала строками; значения те же (проверено рецензентом) |
| Шаг 6 «Before a procedure», 3 строки | Голубые заметки шага «read the factors» с префиксом «Before a procedure:»; та же мысль про плазму — в заметке исхода острой печёночной недостаточности | Дословно |

### Red flags → ключ

| Строка Red flags | Где в ключе |
|---|---|
| Активное/внутричерепное кровотечение → ED/PICU now, IV vitamin K, визуализация, PCC/плазма | sick, первый ответ (picu) |
| Ill newborn → HSV, sepsis, acyclovir + antibiotics now | sick (picu) + в исходе кровотечения «Also now» |
| Энцефалопатия, гипогликемия, АЛТ в тысячах → ОПН, call now, не ждать | sick (picu) + в исходе кровотечения «Also now» |
| МНО не корригируется витамином K ≥ 1,5 / ≥ 2,0 → PALF, call now | sick (новый ответ, picu) + «Still prolonged: read the factors» (picu) + заметка исхода DIC |
| Sepsis/shock + low platelets/fibrinogen → DIC, PICU | sick (picu) |
| Young infant, INR out of proportion → admit, hepatology today | sick (floor) |
| Infant + jaundice/pale stools → cholestasis, vitamin K + fractionated bilirubin today | sick (step) → карточка chol_0_3m → Vitamin K trial |
| INR > 1.5 in a well child → vitamin K, hepatology today | Шаг «Is the INR real?», жёлтая заметка + «Vitamin K trial», жёлтая заметка |

Все строки Red flags обеих карточек теперь COVERED со своей срочностью.
