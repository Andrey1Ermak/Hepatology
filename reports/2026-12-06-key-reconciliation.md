# Сверка «было → стало»: алгоритм-определитель (макет F-2026-12-04-7)

2026-12-06. Карточки `ast_isolated` и `alt_elevated`. Старые пути (`Content/Pathways/ast_isolated.json`, `alt_elevated_{neo,infant,child,teen}.json`) **не удалены**: они лежат рядом, проверяются тестами, и флаг `FeatureFlags.showsDecisionKeys = false` возвращает их на экран одной правкой. Новый алгоритм — `Content/Keys/ast_isolated.json`, `Content/Keys/alt_elevated.json`.

## Как проверялось

1. **Автоматически, по тексту.** Скрипт сравнил каждую строку старых путей (заголовки разделов, условия, плашки, подписи, строки) с текстом ключа. Каждая строка, которой нет в ключе дословно, приведена ниже с объяснением. Остальные (все пороги, дозы, сроки, действия) перенесены **дословно**.
2. **Автоматически, по ссылкам** (тест `testDecisionKeyKeepsEveryPathwayLink`): ключ ведёт ровно на те же карточки и калькуляторы, что и старые пути. Если ссылка пропадёт, тесты упадут.
3. **Автоматически, по устройству ключа** (тест `testEveryDecisionKeyIsSoundAndOwned`): у каждого ответа есть исход или следующий шаг (нет тупиков), каждый шаг достижим, нет циклов, в каждом шаге не меньше двух ответов.

## ast_isolated

Порядок шагов изменён по предложению аудита Red flags (задача F-5/F-7, п. 2): **первый шаг — «Is the child sick?»**, затем «Is it really isolated?». Раньше было наоборот (1 isolated, 2 sick).

| Было (старый путь) | Стало (ключ) | Смысл/срочность |
|---|---|---|
| «1 · Is it really isolated?», «2 · Is the child sick?», «3 · Muscle first: repeat with CK», «4 · Well child, AST alone → macro-AST» | Названия шагов без номеров; номер ставит приложение по пройденному пути (1, 2, 3…). Порядок: Sick → Isolated → CK → macro-AST | Номера — навигация. Порядок «sick» первым — по аудиту |
| «Go to step 2 / 3 / 4» | Ответ ведёт на следующий шаг сам | Навигация |
| Исходы шага «sick» в порядке: рабдомиолиз, миокардит, шум, гемолиз, Вильсон | Тот же текст, порядок по срочности: Вильсон (picu) → рабдомиолиз (ED now) → миокардит (ED now) → гемолиз (today) → шум (today) → «Well» | Подсказка «Take the first that fits, top down» — самый срочный исход выбирается первым. Все пороги и сроки дословно |
| «Hemolysis workup (step 2)» (ветка CK normal) | «Hemolysis workup: CBC, reticulocytes, LDH, haptoglobin, bilirubin, DAT» | Вместо ссылки на шаг — сам состав обследования из шага 2; «today» не добавлено (в старом пути здесь его тоже не было: ребёнок здоров) |
| «AST alone» | «Nothing — AST alone» | Формулировка ответа на вопрос «What else is abnormal?» |
| Строка «Hemolyzed sample? … Redraw by clean venipuncture before anything else.» | Та же строка, выделена жёлтой плашкой (warn) | Без изменений текста |
| Строка «Newborn: CK is high after delivery…» | Та же строка, информационная плашка | Без изменений текста |

## alt_elevated

Выбор возраста перенесён внутрь алгоритма: первый вопрос ключа — «How old is the child?» (0–28 days / 1–12 months / 1–10 years / 11–18 years). Ответ также переключает блок «ALT norms for age», как раньше чипы Age.

### Все возрасты

| Было | Стало | Смысл/срочность |
|---|---|---|
| Номера разделов «1 · …», «2 · …», «Go to step N» | Номера ставит приложение; переходы — сами ответы | Навигация |
| Раздел «5 · Traps» (4 строки в конце пути): AST > ALT → CK; изолированная AST → macro-AST; изолированная ЩФ → GGT first…; изолированная ГГТ → … | Шаг 2 «Which test is raised?» — ответы: «ALT, with or without AST» / «AST > ALT, or ALT and AST both up in a boy» → «CK before any other liver test» (и дальше) / «Isolated AST with normal ALT and CK» → «Think macro-AST» + карточка / «ALP raised alone, ALT normal» → «GGT first; think growth, transient hyperphosphatasemia, rickets» + карточка / «GGT raised alone, ALT normal» → «Enzyme-inducing drugs, IBD (sclerosing cholangitis), range for age» + карточка | Ловушки стали развилкой в начале — их нельзя пролистать. Текст разбит на «условие → действие» без изменений |
| Ветка «New drug or supplement» → «Stop or review it now — do not wait it out» (оранжевая ветка шага 4) | Жёлтая плашка в шаге «Repeat or investigate»: «New drug or supplement: stop or review it now — do not wait it out.» | Показывается всегда на этом шаге, а не как отдельный ответ: иначе ребёнок с препаратом и ALT > 10 × ULN ушёл бы по одной ветке и не дошёл до другой |
| Ветки «Well · ALT < 5 × ULN · no red flags», «ALT 5–10 × ULN», «ALT > 10 × ULN» | Вопрос «How high is ALT?» с теми же ответами и исходами; после «Repeat panel…» — шаг «After the repeat» | Без изменений исходов |
| «Still raised on repeat · ALT < 5 × ULN» → «Tier 1 workup…» | Шаг «After the repeat», ответ «Still raised · ALT < 5 × ULN» → тот же исход | Без изменений. **Добавлено:** на повторе «ALT 5–10 × ULN» и «ALT > 10 × ULN» — те же исходы, что в шаге «How high is ALT?» (раньше ветки ALT не привязывались к первому/повторному анализу) |
| Строка «ALT > 15 × ULN with no clear cause: send an acetaminophen level now.» | Красная плашка в шаге «Is the child sick?» | Видна всегда на первом шаге |
| «If still raised · tiers»: исходы tier 1 → tier 2 → tier 3 → exome / biopsy | Шаги «If still raised · tiers» → «After tier 2» → «After tier 3» с теми же исходами; строка tier 3 — под исходом «Pediatric hepatology: tier 3»; правило 3–6 месяцев — в заметках шага | **Добавлено:** ответ «Cause found» → «Manage the cause — see Don't miss and the linked cards» на каждом уровне (раньше такого исхода не было: путь знал только «unrevealing»). Клинических чисел не добавляет |

### 0–28 дней

| Было | Стало | Смысл/срочность |
|---|---|---|
| Строка «Still ≥ 2.0 after vitamin K → PALF criteria met (row above).» | Ответ «INR > 1.5» → «IV vitamin K, recheck INR; same-day hepatology / NICU» и дальше шаг «INR after vitamin K»: «Still ≥ 2.0 after vitamin K» → «PALF criteria met — call NICU / transplant center now» | «row above» = «Call NICU / transplant center now» — подставлено явно. Ответ «Below 2.0» ведёт к «bigger picture» |
| Порядок исходов «sick»: энцефалопатия…, INR > 1.5, HSV, желтуха | Энцефалопатия… (picu) → HSV (picu) → INR > 1.5 (step) → желтуха (step) → «None of these» | По срочности; текст дословно. После желтухи путь продолжается к «bigger picture» |
| «3 · Well newborn, isolated rise»: строка «AST > ALT → CK; consider hemolysis and birth trauma.» | Ответ «AST > ALT» → «CK; consider hemolysis and birth trauma» + карточка Isolated AST | Разбито на условие → действие |

### 11–18 лет

| Было | Стало | Смысл/срочность |
|---|---|---|
| Внутри ветки «Well · ALT < 5 × ULN»: «Obesity and ALT ≥ 80 U/L» → «Do not repeat — tier 1 at this visit (ESPGHAN SIG 2026)»; «Otherwise» → «Repeat panel…» | Два ответа: «Well · ALT < 5 × ULN · obesity and ALT ≥ 80 U/L» и «Well · ALT < 5 × ULN · no red flags — otherwise» с теми же исходами | Без изменений |
| «Focused panel (First contact); then manage as metabolic dysfunction-associated steatotic liver disease (MASLD)» | «Focused panel (First contact); then manage as MASLD» (полное название — в вопросе шага) | Сокращение после раскрытия |
| Строка «ALT ≥ 2 × ULN or rising → full tier 1, adding anti-LKM1.» | Та же строка в заметках шага + ответ «No, or ALT ≥ 2 × ULN or rising — work through the tiers» | Без изменений |

### 1–10 лет, 1–12 месяцев

Все строки «what to weigh» перенесены дословно в заметки шага «Child · what to weigh» / «Infant · what to weigh». Исход «MASLD suspected, but the child is under 8 y or not overweight» — ответ шага с тем же текстом. У младенца «+ glucose» в повторе и «Tier 1 workup and pediatric hepatology referral» сохранены.

## Исправления после клинического ревью (3 blocking)

Рецензент нашёл, что «один ответ за раз» превращал действия, которые раньше были видны вместе, в выбор «или — или». Исправлено:

1. **Срочные исходы шага «Is the child sick?» больше не обрывают путь.** После NAC, «Fractionated bilirubin today», «Same-day hepatology», «Retest in 24–48 h», «Priority hepatology referral» (и у новорождённого после ацикловира и билирубина) ключ ведёт в шаг **«Check the INR»**. Там INR > 1.5 → витамин K (тот же исход, что раньше), а затем дальше по алгоритму. Подсказка шага: «Several fit? Take the top one — the key then brings you to the rest.»
2. **Новорождённый, INR после витамина K:** «Still ≥ 2.0 after vitamin K, or ≥ 1.5 with encephalopathy» → PALF, звонить сейчас (критерий PALF целиком, как в первой строке шага). Предупреждение о GALD перенесено в первый шаг, чтобы его видели все.
3. **Подросток, MASLD:** первым идёт «ALT ≥ 150 U/L or GGT ≥ 60 U/L → Full tier 1 now… not MASLD until proven», затем «Obesity… ALT < 2 × ULN». Добавлена подсказка «take the top one»; после «Focused panel» путь продолжается к уровням обследования.
4. **Всегда видимые предупреждения:** «New drug or supplement: stop or review it now» и (у подростка) «Ask directly: alcohol, anabolic steroids…» — заметки шага «Which test is raised?», через который проходит каждый ребёнок без исхода PICU. Ответ «AST > ALT, or ALT and AST both up in a boy → CK before any other liver test» стоит **первым** (ловушка Дюшенна раньше ответа «ALT»).

Мелкие: у ребёнка ответ «No — work through the tiers» → «Otherwise — work through the tiers».

## Что не переносилось

Ничего не удалено. Red flags на обеих карточках **оставлены** до решения автора по макету (шаги 3–4 задачи F-5/F-7).

После повторного ревью: ответ «Isolated AST with normal ALT and CK» стоит в шаге «Which test is raised?» первым (раньше его перекрывал ответ про CK); у новорождённого в «bigger picture» добавлен ответ «Neither yet → Act on the tests sent above; repeat ALT and AST».
