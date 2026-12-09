# Сверка «было → стало»: раскатка ключа-определителя (F-2026-12-06-1), проход 3

2026-12-09. Карточки `neo_jaundice` и `unconj_bili`. Старые пути (`Content/Pathways/neo_jaundice_early.json`, `neo_jaundice_prolonged.json`, `unconj_bili_infant.json`, `unconj_bili_child.json`) **не удалены**: флаг `FeatureFlags.showsDecisionKeys = false` возвращает их вместе с выбором возраста. Плашка Red flags пока на экране (D-2026-12-07-2); все её строки уже есть в ключе (таблицы ниже).

## Как проверялось
1. Каждая строка старого пути сравнена с текстом ключа: исходы и заметки перенесены дословно. Ниже — только то, что изменилось.
2. `testDecisionKeyKeepsEveryPathwayLink`: ключ и пути ведут на одни и те же карточки и калькуляторы.
   - neo_jaundice: inr_prolonged, chol_0_3m, chol_preterm_pn, unconj_bili, c_conj_bili;
   - unconj_bili: neo_jaundice, alt_elevated, ref_norms, c_conj_bili.
3. `testEveryDecisionKeyIsSoundAndOwned`: нет тупиков, циклов и недостижимых шагов.
4. Клиническое ревью (см. отчёт дня).

## neo_jaundice

Порядок шагов: **Age** → *Under 2 weeks*: Is the newborn sick or bleeding? → Look at the stool and urine → Read the direct or conjugated value → Unconjugated in the first 2 weeks; *2 weeks and older*: Is the infant sick or bleeding? → Fractionate every jaundiced infant → Conjugated or not? → Prolonged unconjugated jaundice.

| Было (путь) | Стало (ключ) | Смысл и срочность |
|---|---|---|
| age_switch «Under 2 weeks / 2 weeks and older» | Первый вопрос ключа «How old is the infant?» с теми же ответами | Без изменений |
| Номера шагов, «Go to step N» | Переходы задают ответы | Только навигация |
| Шаг 1 (оба пути): 4–5 исходов «sick or bleeding» | Шаг sick: те же исходы, отсортированы по срочности (picu → floor). Подсказка «act on every line that fits» | Тексты дословно |
| «Bleeding — umbilical stump…» | «Bleeding … — **or a prolonged INR**» | Строка Red flags «Bleeding or prolonged INR: vitamin K IV now» |
| Галактоземия → floor, конец пути | Тот же исход, затем → стул (act and read on) | Формула — по GalNet 2017 (долг, см. ниже) |
| «Visible jaundice in the first 24 hours» → floor | «**Neonatal team now.** Pathologic until proved otherwise…», затем → стул | Срочность из Red flags («neonatal team now») |
| Шаг 2 «Look at the stool and urine» / «Fractionate every jaundiced infant» | Шаги early_stool / late_fraction: заметки дословно (строка «do not wait for 3–4 weeks» — жёлтая) | Без изменений |
| Шаг 3 «Read the direct…» (4 строки, 3 исхода) | early_direct: заметки дословно; «Never divide…» — жёлтая, Davis 2011 — голубая | Исход ≥ 1.0 mg/dL несёт и ссылку на chol_0_3m, и калькулятор c_conj_bili, как в пути |
| Шаг 3 «Conjugated or not?» (≥ 2 нед) | late_direct: дословно | — |
| Шаг 4 (< 2 нед): «Near or above the AAP 2022 phototherapy threshold» → «Neonatal team: phototherapy…» | «**Neonatal team now**: phototherapy…» | Срочность из Red flags |
| Шаг 4 (≥ 2 нед): 2 исхода | late_unconj: **новый** первый ответ «Total bilirubin at or near the AAP 2022 phototherapy threshold → Neonatal team now», затем 2 исхода дословно; «Take the top one that fits» | Строка Red flags 7 (раньше её не было в пути ≥ 2 нед) |

### Red flags → ключ (neo_jaundice)
| Строка Red flags | Где в ключе |
|---|---|
| Pale stools or dark urine at any age → fractionated bilirubin and INR today; hepatology same day — atresia | early_stool и late_fraction, первый ответ (step) |
| Direct or conjugated ≥ 1.0 mg/dL at any total → call GI/hepatology today | early_direct и late_direct, первый ответ (step) |
| Jaundiced and sick → ED now; blood and urine culture, glucose, INR | sick (оба), picu |
| Galactosemia possible → urine reducing substances first, then galactose-free formula | sick (оба), floor |
| Bleeding or prolonged INR → vitamin K IV now | sick (оба), picu, «or a prolonged INR» |
| High-pitched cry, arching, abnormal tone → ED now | sick (оба), picu, первый ответ |
| First 24 h or near the AAP 2022 threshold → neonatal team now | early_sick (first 24 h), early_unconj и late_unconj (threshold) |

## unconj_bili

Порядок шагов: **Age** → *Under 28 days*: на neo_jaundice; *1–12 months*: Is the infant sick? → Is it really unconjugated? → Hemolysis? → Screen, thyroid, feeding → Well, breastfed, unconjugated; *1–10 / 11–18 years*: Is the child sick? → Is it really unconjugated? → Hemolysis? → Drugs, fasting, illness → Repeat when well.

| Было (путь) | Стало (ключ) | Смысл и срочность |
|---|---|---|
| age_switch «1–12 mo / 1–18 y» | Ответы 1–12 months (infant), 1–10 years (child), 11–18 years (teen); оба старших — в одну ветку | Возраст карточки ставится точнее; ветка та же |
| Строка «Under 28 days: neonatal team — AAP 2022» (ссылка neo_jaundice) | Ответ «Under 28 days» на первом шаге → исход с той же фразой и ссылкой | Без изменений |
| Младенец: шаг 1 «Is it really unconjugated?», шаг 2 «Is the infant sick?»; строка «Pallor, rapid heart rate or poor feeding: go to step 2 first» | Шаг sick **первым**, затем «Is it really unconjugated?» | Порядок по самой строке пути и правилу «sick first»; строка-указатель больше не нужна |
| Шаг 2: 3 исхода + строка о молярном отношении | infant_sick: исходы дословно (picu → floor), формула отношения — голубая заметка. После гемолиза и порога фототерапии — переход к «really unconjugated?» | Добавлено продолжение; срочность прежняя |
| Шаг 1: 5 строк, 3 исхода | infant_conj: строки дословно (кроме перенесённых выше), «Never divide…» — жёлтая | — |
| Шаг 3: arm «Hemolysis» с DAT+ / DAT− и строкой Kaplan 1997 | Вопрос «Signs of hemolysis?»: «Hemolysis, DAT positive» / «Hemolysis, DAT negative» / «No hemolysis»; Kaplan — голубая заметка | Дословно |
| Шаг 4: 3 исхода | infant_screen: дословно | — |
| Шаг 5: 2 исхода, 2 строки | infant_well: исход «Formula-fed, … 3 months, … rising» поставлен **первым**, «Take the top one that fits» | Ответы пересекались (растущий билирубин у «процветающего» ребёнка) — теперь выигрывает исход с направлением в гепатологию |
| Ребёнок: шаг 1 (3 исхода) | child_sick: острый Вильсон (picu) первым, затем гемолиз (floor), Криглер–Найяр (step) | Дословно, по срочности |
| Шаг 2: 3 строки, 3 исхода | child_conj: светлый стул первым, затем «not isolated» → alt_elevated | Порядок по срочности |
| Шаги 3–4 | child_hemolysis, child_drugs: дословно; строка о пигментных камнях — жёлтая | — |
| Шаг 5: arm «Gilbert pattern» и «Above the Gilbert range» | child_repeat: «Above the Gilbert range…» первым, затем «Gilbert pattern…»; «Take the top one that fits» | Ответы взаимоисключающие по порогу; желтуха с младенчества перекрывает «Gilbert» |

### Red flags → ключ (unconj_bili)
| Строка Red flags | Где в ключе |
|---|---|
| Under 28 days → neonatal team, AAP 2022 | age → «Under 28 days» |
| Poor feeding, lethargy, high-pitched cry, arching → ED now; sepsis | infant_sick, picu, первым |
| Near the AAP 2022 threshold, B:A ratio ≥ 1.0, rising without hemolysis → admit, phototherapy now; hepatology today | infant_sick, floor |
| Pallor, dark urine, rapid heart rate → ED now; Coombs-negative + low ALP in a sick child → acute Wilson, INR now, transplant center now | infant_sick и child_sick (floor); child_sick — Вильсон (picu) |
| Known Crigler–Najjar with fever, vomiting or fasting → same-day bilirubin and albumin | child_sick, step |
| Pale stools at any age → same-day hepatology; direct ≥ 1.0 or > ULN in an infant → hepatology today, atresia | infant_conj, child_conj (step) |

## Долг: галактоземия (GalNet 2017, рек. 4)
| Было | Стало | Где |
|---|---|---|
| «feed a soy-based or elemental formula» | «feed a galactose-free formula: soy-based, extensively hydrolyzed casein or elemental (GalNet 2017); sick after sucrose or fructose (hereditary fructose intolerance possible): elemental (expert opinion)» | ключ, оба пути |
| Red flags: «feed a soy-based or elemental formula» | «feed a galactose-free formula: soy-based, extensively hydrolyzed casein or elemental (GalNet 2017); elemental if hereditary fructose intolerance is possible» | карточка |

## Правки после клинического ревью (круг 1: 4 blocking, 7 non-blocking — все внесены)
| Было (первая версия ключа) | Стало | Почему |
|---|---|---|
| unconj_bili: «Under 28 days» — конечный исход → neo_jaundice | Тот же исход, затем → infant_sick («then go on here») | B1: 2–4-недельный младенец, пришедший из neo_jaundice, ходил по кругу и не доходил до гемолиза и щитовидной железы. В старом пути это была строка, а не выход |
| neo_jaundice < 2 нед: вопрос о пороге фототерапии только в шаге unconj | **Новый** ответ в early_sick: «Total bilirubin at or near the AAP 2022 phototherapy threshold, or rising fast → Neonatal team now: phototherapy…; hemolysis workup», затем → стул | B2: при повышенном прямом (дни 1–3, диазо) ключ заканчивался раньше шага с порогом; в старом пути все разделы были видны сразу |
| unconj_bili ребёнок/подросток: нет энцефалопатии | **Новый** первый ответ child_sick: энцефалопатия → ED now (picu) | B3: строка Red flags без ограничения по возрасту (Криглер–Найяр I у ребёнка) |
| Галактоземия: «urine reducing substances first / now, before the switch; then stop…» | «Stop breast milk and lactose formula now, on suspicion — do not wait for results. Send urine reducing substances before the switch only if it costs no time…» (карточка, пути, ключ) | B4: GalNet 2017 рек. 4 — «immediately … without waiting for confirmation»; как в chol_0_3m |
| sick → ED now (кормление не упомянуто) | Жёлтая заметка: «galactosemia possible — stop lactose feeds now» | N1 |
| late_unconj: «Take the top one that fits» | «Several fit? … act on every line that fits» | N2: новый верхний ответ не должен скрывать ТТГ и плохую прибавку |
| infant_sick без Криглер–Найяра | «Known Crigler–Najjar with fever, vomiting or fasting» → same day (step) | N3: строка Red flags без ограничения по возрасту |
| child_sick: гемолиз → ED now | + «DAT negative or low ALP: think acute Wilson disease — INR now, call hepatology» | N4 |
| infant_well: два ответа | + «None of these → Hepatology clinic: repeat fractionated bilirubin» | N5: устойчивый умеренный билирубин не подходил ни под один |
| infant_conj: исходы без ссылки | Ссылка на chol_0_3m (и в путь `unconj_bili_infant.json` — паритет ссылок) | N6 |
