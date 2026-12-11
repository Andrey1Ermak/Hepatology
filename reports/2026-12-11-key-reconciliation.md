# Сверка «было → стало»: раскатка ключа-определителя (F-2026-12-06-1), проход 5 (последний)

2026-12-11. Карточка `chol_0_3m` (флагман). Старые пути `Content/Pathways/chol_0_3m_neo.json` и `chol_0_3m_infant.json` **не удалены**: флаг `FeatureFlags.showsDecisionKeys = false` возвращает их. Плашка Red flags пока на экране (D-2026-12-07-2); все её строки уже есть в ключе (таблица ниже).

## Как проверялось
1. Ключ собран скриптом прямо из JSON путей: тексты исходов, строк и подписей переносятся байт-в-байт, а не перепечатываются.
2. `testDecisionKeyKeepsEveryPathwayLink`: ключ и пути ведут на одни и те же карточки (inr_prolonged, ref_genetics, ref_metabolic, chol_preterm_pn, ref_imaging, ref_biopsy, kasai_fever) и калькуляторы (c_vitamins, c_kasai_clock, c_conj_bili).
3. `testEveryDecisionKeyIsSoundAndOwned`: нет тупиков, циклов и недостижимых шагов.
4. Сценарий 1 (§4.6) теперь идёт **по ключу**, а не по скрытому пути (ScenarioTests).
5. Клиническое ревью (см. отчёт дня).

## Почему без вопроса о возрасте
Пути 0–28 дней и 1–3 месяца совпадали дословно во всех общих шагах. Отличия: только у новорождённых был шаг «Clues → branch», только у младенцев — «Older than 90 days» и «After the Kasai». Все три применимы в обоих возрастах, поэтому в ключе они есть у всех, а вопрос о возрасте ничего бы не менял (D-2026-12-11-1).

## chol_0_3m

Порядок шагов: Is the infant sick? → Day-1 exclusions and clues → Stool first → Parallel, not serial → (Older than 90 days | Biopsy read | Atresia unlikely) → After the Kasai.

| Было (пути) | Стало (ключ) | Смысл и срочность |
|---|---|---|
| Выбор возраста (age_switch, 2 пути) | Нет вопроса; все шаги обоих путей в одном ключе | Новорождённые получили шаги «>90 days» (не сработает до 90 дней) и «After the Kasai»; младенцы 1–3 мес — шаг «Clues» (раньше был только у новорождённых) |
| Номера шагов, «Go to step N» | Переходы задают ответы | Только навигация |
| Шаг 1, 8 исходов в порядке: looks sick → liver failure → galactosemia → bleeding → INR → hypopituitarism → ARC → well | sick: те же 8 ответов **дословно**, порядок по срочности: liver failure (picu) → active bleeding (picu) → looks sick (floor) → galactosemia (floor) → hypopituitarism (floor) → INR (step) → ARC (step) → well; у каждого исхода переход дальше | Самое срочное первым; подсказка «act on every line that fits» |
| — | sick, заметка (жёлтая): «Order the workup by the fastest clock…» | Мысль из раздела Why этой же карточки; новых фактов нет |
| Шаг 2: 6 строк «Day-1 exclusions» (ссылки ref_metabolic, c_vitamins) и исход «All done → step 3» | clues: 6 заметок дословно, со ссылками | — |
| Шаг 3 (только neo): 5 строк-подсказок и «No clue… atresia still runs in parallel» | clues: 5 ответов (метка = признак, исход = вывод дословно + «Atresia still runs in parallel.»), шестой — «No clue, or a clue being worked up»; все ведут к стулу | Строки стали ответами; ссылки inr_prolonged и chol_preterm_pn сохранены |
| Шаг 4 (neo) / 3 (infant): строка о стуле | stool, заметка дословно | — |
| Калькулятор c_conj_bili на исходе «Pigmented, ≥ 1.0» | Там же + заметка «Cholestasis: direct or conjugated ≥ 1.0 mg/dL» | Порог прежний |
| «Pale, clay-colored or white stools» → step, call hepatology and surgery today | stool, первый ответ дословно, c_kasai_clock | Без изменений |
| — (только в Red flags) | stool, **новый** ответ «Pigmented stools, direct or conjugated bilirubin rising» → step «Call pediatric hepatology and surgery today: biliary atresia until proved otherwise…» | Строка Red flags 4 (аудит 05.12: PARTIAL) — теперь COVERED, «same day» сохранено |
| «Pigmented, direct ≥ 1.0» → «Atresia is still possible — finish the parallel workup within one or two days» | stool, третий ответ дословно | — |
| — | stool, **новый** ответ «Pigmented, direct below 1.0» → «Above the lab range is still not normal — early biliary atresia can look like this: follow the Neonatal Jaundice key. Within the lab range: not cholestasis now…», ссылка neo_jaundice; тот же исход добавлен и в оба старых пути (паритет ссылок) | По ревью (blocking): значение выше лабораторной нормы, но ниже 1.0 — не норма (ключ neo_jaundice; AAP 2025; Harpavat 2011) |
| Шаг 5/4 «Parallel, not serial»: 7 строк (ссылки ref_imaging, ref_genetics) | parallel: 7 заметок дословно | — |
| Шаг 6/5 «Decide», ветка sev: 2 строки + исход floor «Intraoperative cholangiogram… this week» | parallel, ответ «High probability, 90 days old or younger — {признаки дословно}» → тот же исход; строка «Do not order HIDA or wait for genetics» — заметка исхода | — |
| Шаг 6 infant «Older than 90 days»: строка Schreiber и 2 исхода | parallel, ответ «High probability, older than 90 days» → шаг late: заметка дословно; decompensated (picu) первым, compensated (step, «this week») вторым | Тексты и срочность прежние |
| Ветка mod «Unclear»: 3 строки + исход step «Liver biopsy within days… Obstructive pattern → cholangiogram. Stools pale or bilirubin rising whatever the biopsy → cholangiogram» | parallel, ответ «Unclear — {признаки}» → тот же исход дословно, 2 строки — его заметки; затем шаг biopsy | — |
| — (было внутри текста исхода) | biopsy: «Obstructive pattern — or stools pale or bilirubin rising, whatever the biopsy» → floor «Cholangiogram: intraoperative cholangiogram, with Kasai under the same anesthetic, in an experienced center — this week»; «No obstructive pattern…» → шаг other | Обструктивная биопсия = высокая вероятность атрезии, поэтому тот же исход, что у ветки sev (D-2026-12-11-1) |
| Ветка mild «Atresia unlikely»: 4 строки + исход dc «Hepatology follow-up within 1–2 weeks… → back to the cholangiogram» | other: 3 строки — заметки дословно (ссылка ref_genetics); исход dc дословно | — |
| (внутри dc: «Stools turn pale or direct keeps rising → back to the cholangiogram») | other, **отдельный** ответ первым → step «Back to the cholangiogram: call pediatric hepatology and surgery today…» | Срочность «today» — из строки Red flags 3–4 |
| Шаг 7 infant «After the Kasai»: 2 исхода + 2 строки | after: 2 строки — заметки (c_vitamins); исходы floor (kasai_fever) и picu дословно | — |
| — | after, третий ответ «Total bilirubin below 2 mg/dL within 3 months…» → dc «Bile drainage: keep the vitamins, nutrition and hepatology follow-up. Any later fever…» | Ответ нужен для пары; порог 2 мг/дл тот же (Superina 2011; Shneider 2016) |

### Правки после клинического ревью
| Где | Что добавлено | Почему |
|---|---|---|
| sick, «Active bleeding» | «Recheck INR the next day; not correcting → liver failure: call a transplant center» | Ключ показывает только выбранный исход; строка Red flags «INR prolonged **or any bleeding**» требует того же у кровотечения |
| sick, «Poor feeding…» | «Galactosemia possible → stop breast milk and lactose formula now» | Больной младенец со рвотой выберет этот ответ, а не строку галактоземии |
| sick, галактоземия | «(HFI possible): elemental (expert opinion)» | Как в neo_jaundice (D-2026-12-09-2) |
| clues, HLH | ссылка inr_prolonged | Ссылка уже была в ключе |
| biopsy, other | заметка «Older than 90 days: check compensation before any Kasai…» | Путь к Kasai в обход шага late |
| biopsy, обструкция | «Call pediatric hepatology and surgery today.» перед «cholangiogram… this week» | Одинаковое слово срочности для одного триггера |
| after | ответ «Still within the first 3 months after the Kasai» → dc «Track total bilirubin monthly… Any fever, paler stools or rising bilirubin is cholangitis until proved otherwise» | Иначе младенцу в первые 3 месяца не подходит ни один ответ |

### Red flags → ключ (chol_0_3m)
| Строка Red flags | Где в ключе |
|---|---|
| Looks sick → ED or admit now; cultures, glucose, INR; IV acyclovir if ALT raised or INR prolonged | sick, ответ 3 (floor) |
| Pale, clay-colored or white stools → hepatology and surgery the same day | stool, ответ 1 (step, «today») |
| …or a rising direct bilirubin → то же | stool, ответ 2 (step, «today»); other, ответ 1 |
| INR prolonged or any bleeding → parenteral vitamin K now; recheck next day; not correcting → transplant center | sick, ответы 2 (picu, кровотечение — теперь с повтором МНО и центром трансплантации) и 6 (step) |
| Liver failure in the first weeks → IV acyclovir before PCR; GALD; transplant center | sick, ответ 1 (picu) |
| Galactosemia possible → stop lactose now; reducing substances; GALT before transfusion | sick, ответ 4 (floor) |
| Hypoglycemia, micropenis, midline defects → never delay glucose; critical sample; hydrocortisone before levothyroxine; no fasting | sick, ответ 5 (floor) |
| Contractures or renal tubular signs → no percutaneous biopsy | sick, ответ 7 (step) |

Итог раскатки: ключи есть у всех 10 карточек-алгоритмов. Следующий шаг F-2026-12-06-1 — убрать плашки Red flags (шаг 4 F-2026-12-04-5), коммит `Rules:` с новой анатомией §3.3/§5 и решение о флаге и старых путях.
