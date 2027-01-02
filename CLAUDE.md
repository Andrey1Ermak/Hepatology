# HepReference — единая инструкция проекта

> Это **единственный** источник правил проекта. Claude Code читает его автоматически в каждой сессии.
> Работа идёт **полностью автономно каждое утро** (§11): команда сама выбирает задачи из [BACKLOG.md](BACKLOG.md) по ситуации дня и сама принимает все решения, записывая неочевидные в [DECISIONS.md](DECISIONS.md).
> Если правило здесь расходится с чем-то ещё, прав этот файл. Меняя правило, сначала меняй его здесь.

---

## 0. Коротко

**HepReference** — iOS-справочник по детской гепатологии для начинающих феллоу. Ведёт от того, с чем пришёл ребёнок, к плану действий за 1–2 минуты: насколько срочно → что назначить → как рассуждать дальше → чего не пропустить → почему так.

- **Язык приложения:** английский (интерфейс, контент, код, комментарии, коммиты). Этот файл и промпты написаны по-русски для автора.
- **Автор и владелец продукта:** Andrew Ermak, MD. В ежедневной работе не участвует: раз в неделю читает `reports/weekly/` и при желании пишет в Feedback (`DECISIONS.md`). Статус `approved` он может поставить сам, если захочет; это ничего не блокирует.
- **Данные пациентов:** никогда. Ни в контенте, ни в коде, ни в примерах.

---

## 1. Структура репозитория

```
Hepatology/                         ← корень git-репозитория
├── CLAUDE.md                       ← этот файл: все правила
├── BACKLOG.md                      ← упорядоченные задачи (спецификации) + журнал прогресса
├── DECISIONS.md                    ← Feedback автора + журнал неочевидных решений команды
├── automation/                     ← автономный режим: DAILY_RUN.md (процесс команды), run_daily.sh (локальный ручной прогон)
├── .github/workflows/daily.yml     ← ежедневный облачный запуск (GitHub Actions, облачный Mac)
├── tools/test.sh                   ← сборка и все тесты
├── design/reference/               ← эталон стиля: слайды уроков автора, сравнение шрифтов
├── design/animations/              ← обучающие GIF для карточек: <id>/ (исходник HTML + светлая и тёмная GIF), render.js, правила — README
├── print/                          ← статические виды ключей (не в бандле): keys/*.pdf (tools/print_keys.py), trees/*.docx — Word-деревья (tools/print_trees.py), tables/*.docx — таблицы для ревью: весь текст каждой карточки в ячейках дерева (tools/print_tables.py + print_tables_map.json)
├── epic/                           ← SmartPhrases для Epic (памятки для родителей, не в бандле): исходники phrases_*.txt, build.py, registry.json (связи с карточками, версии, сверка), CHANGES.md (что перевставить в Epic); обновляются в каждом прогоне — automation/DAILY_RUN.md, раздел «Фразы для Epic»
├── reports/                        ← отчёты: YYYY-MM-DD.md, weekly/, latest.txt, shots/
├── logs/                           ← логи прогонов (локально, не коммитятся)
├── .claude/settings.json           ← права для автономного прогона
├── tools/sync_sources.py           ← ежедневная синхронизация с репозиторием уроков
├── tools/library.py                ← библиотека полных текстов (§6a)
├── sources/                        ← сырьё от автора (Claude только читает)
│   ├── reading-final/              ← клон github.com/Andrey1Ermak/reading-final (не коммитится)
│   │   ├── Hepatology_Year_Plan.docx   ← годовой план (26 блоков × 14 дней) — каноническая версия
│   │   └── hepatology/             ← уроки: BB-DD_Topic.pptx (дек) + BB-DD_Topic_audio.pdf (текст главы)
│   ├── extracted/                  ← текст, извлечённый из уроков (генерируется, не коммитится)
│   └── sync_state.json             ← последний обработанный коммит уроков
├── library/                        ← полные тексты, которые приносит автор (§6a)
│   ├── WANTED.md                   ← что нужно принести (генерируется из catalog.json)
│   ├── catalog.json                ← реестр: wanted → received → noted → applied
│   ├── inbox/  pdf/  text/         ← PDF и их текст — только на Mac автора, не коммитятся
│   └── notes/<id>.md               ← конспекты полных текстов (коммитятся; по ним работает облако)
├── drafts/                         ← черновики карточек в Markdown (drafts/<card_id>.md)
└── ios/HepReference/               ← приложение
    ├── project.yml                 ← XcodeGen: единственный источник настроек проекта
    ├── HepReference/
    │   ├── App/                    ← точка входа, launch screen
    │   ├── Models/                 ← Card, Block, PathwayNode, CardLibrary, Manifest…
    │   ├── Views/                  ← экраны, блоки (Blocks/), деревья (Pathway/), калькуляторы (Calculators/)
    │   ├── Calculators/            ← логика калькуляторов (чистые функции) + NumericCalcRegistry
    │   ├── DesignSystem/           ← отступы, шрифты, цвета, общие компоненты
    │   ├── Content/                ← ВЕСЬ клинический контент (JSON)
    │   │   ├── manifest.json       ← порядок и категория каждой карточки
    │   │   ├── Cards/              ← <card_id>.json
    │   │   ├── Keys/               ← <key_id>.json — алгоритм-определитель (блок `key`, §5.3)
    │   │   ├── (Pathways/)         ← удалена: старые алгоритмы, формат спит (§5.3a, D-2026-12-25-1)
    │   │   ├── Calculators/        ← chip_screen: <calc_id>.json
    │   │   ├── ScoreCalcs/         ← score_calc: <calc_id>.json
    │   │   └── Registry/           ← реестры (появляются в день 3): guidelines, labs, plan, cases, synonyms
    │   ├── Assets.xcassets/        ← иконка и цветовые токены дизайн-системы (§12)
    │   └── Resources/Fonts/        ← не нужен после перехода на Avenir Next (§12)
    └── HepReferenceTests/          ← юнит-тесты + ContentIntegrityTests (шлюз релиза)
```

`HepReference.xcodeproj` — **генерируемый файл**. Не редактировать руками: правим `project.yml` и запускаем `xcodegen generate`.

---

## 2. Сборка и тесты

```bash
tools/test.sh        # xcodegen generate + все тесты на первом доступном симуляторе iPhone
```
Полный лог последнего прогона тестов — `/tmp/hep-test.log`.

Снимок экрана (после сборки):
```bash
tools/screenshot.sh reports/shots/YYYY-MM-DD-<что>.png    # запускает приложение на симуляторе и сохраняет снимок
```

Окружение: Xcode 26.6, iOS deployment target 17.0, Swift 5, XcodeGen в `/usr/local/bin`.

**Правило:** день не закрыт, пока `TEST SUCCEEDED`. Новые JSON-файлы в `Content/` попадают в бандл автоматически (папка подключена как folder reference), но новые `.swift` требуют `xcodegen generate`.

---

## 3. Продукт

### 3.1. Пользователь и обещание
Феллоу 1–2 года: ночной звонок, консультация в отделении, первый амбулаторный визит. За 1–2 минуты приложение даёт:
1. **Срочность** — красные флаги и кому звонить сейчас.
2. **Первый контакт** — список назначений с кнопкой «Скопировать».
3. **Ход рассуждений** — по возрасту и по результатам.
4. **Не пропустить** — лечимые и срочные причины.
5. **Почему** — механизм, жемчужины, расхождения руководств, случаи. Этот слой по умолчанию свёрнут.

### 3.2. Принципы (проверяются на каждой карточке)
| Принцип | Проверка |
|---|---|
| Вход по проблеме, не по диагнозу | Карточка открывается с главного экрана по симптому или находке |
| Возраст — первый выбор | Если причины зависят от возраста, первый вопрос ключа — возраст |
| Не больше 3 нажатий до назначений | Главная → плитка → карточка → блок `workup` |
| Красные флаги первыми | Первый блок карточки — ключ; его первый вопрос (после возраста) — «Is the child sick?» со всеми флагами «now» |
| Нет тупиков | Каждый исход алгоритма: действие, `link_card_id`, `link_calc_id` или «call …» |
| Свежесть видна | Внизу карточки — одна строка `hepCitation`: источники, год, дата проверки «Checked MM/YYYY» (F-2026-12-12-5, D-2026-12-13-1) |
| Одинаковая анатомия | Порядок блоков по §3.3 |

### 3.3. Анатомия карточки-алгоритма — обязательный порядок блоков

| # | Раздел (заголовок в приложении) | Тип блока | Слой |
|---|---|---|---|
| 1–3 | **Algorithm** | `key` (`Content/Keys/<id>.json`): шаг 1 — возраст, если от него зависят причины; затем «Is the child sick?» — все красные флаги со срочностью (now / today / ED / call); дальше — дихотомический определитель до исхода | Duty |
| 4 | **First contact** | `workup` | Duty |
| 5 | **Don't miss** | `list` | Duty |
| 6 | **Why** | `text` | Learn |
| 7 | **Pearls & pitfalls** | `pearls` | Learn |
| 8 | **Guidelines** | `guideline_compare` | Learn |
| 9 | **Test yourself** | `case` | Learn |
| 10 | **Links** | формируется автоматически (next / refs / calcs / study / linked from) | — |

Строки 1–3 объединены в один блок по Feedback F-2026-12-04-5/-7 и F-2026-12-06-1 (D-2026-12-12-1): отдельных Red flags и Age больше нет. Номера в столбце # — позиции §3.3 в коде (`ContentGate.Section`, `CardAnatomy`); на экране разделы нумеруются подряд по показанным (I, II, III…); если на карточке показан один раздел (только ключ), у него нет ни заголовка «Algorithm», ни номера (F-2027-01-01-1; `h` в JSON остаётся для шлюза и печати, VoiceOver называет блок «Algorithm»). Замороженный откат (`note` Red flags → `age_switch` → `pathway` у 10 первых карточек, флаг `showsDecisionKeys`) удалён на аудите v0.2 (D-2026-12-25-1); связи старых путей закреплены тестом `testDecisionKeyKeepsEveryRemovedPathwayLink`. Все карточки — **только с ключом**; шлюз запрещает Red flags, `age_switch` и `pathway` рядом с ключом.

Справочные карточки (A–G) свободнее по структуре, но всегда с источниками и датой проверки. Блоки слоя *Learn* скрываются в режиме *Duty* (появится в день 46).

### 3.4. Цикл «учёба → практика»
Годовой план (`sources/reading-final/Hepatology_Year_Plan.docx`) и приложение связаны напрямую:
- ежедневная презентация → «Вопрос дня», «Механизм», «Тонкости», «Итог» → разделы Why / Pearls / шаги алгоритма соответствующей карточки;
- синтез дня 14 → `guideline_compare` и `case`;
- карточка ссылается на блок и день плана (`plan`), а вкладка Study показывает карточки по сегодняшнему дню плана.

**Уроки появляются каждую ночь** в `Andrey1Ermak/reading-final/hepatology/` (автоматическая задача автора). Поэтому **каждый рабочий день начинается с синхронизации** (§9, шаг 0): новые и изменённые уроки извлекаются и вносятся в карточки.

**Правила синхронизации:**
- Урок `BB-DD` относится к блоку BB, дню DD плана. Связанные карточки ищутся по `plan` в карточках (и `plan.json`, когда он есть), иначе — по колонке plan в §4.5.
- **Карточка уже есть** → перенести новое: механизм → Why; тонкости → заметки `pearl`/`pitfall` в том узле ключа, где они нужны для решения (у карточек с ещё не перенесённым блоком `pearls` — в него); «итог: что сделаю иначе» → шаги ключа или `orders` узла (у ещё не перенесённых — `workup`); сравнение руководств → `guideline_compare`; синтез дня 14 → `case`. Новые руководства → `guidelines.json`. Каждое изменение — в отчёт. **Объём:** в обычный день (уроки `BB-01…BB-13`) сразу публикуется только то, что меняет безопасность или исправляет ошибку; остальное — в `## Inbox` черновика с пометкой `→ publish` и публикуется при синтезе `BB-14` или сборке карточки (правило «Лёгкая синхронизация», automation/DAILY_RUN.md).
- **Карточки ещё нет** → дописать в `drafts/<card_id>.md` раздел `## Inbox` (урок · 3–10 тезисов, которые должны попасть в карточку). Этот inbox читается в день сборки карточки.
- Урок не меняет пороги и дозы молча: если он расходится с карточкой, решить по иерархии доказательств (§6), показать расхождение в `guideline_compare` и записать решение в DECISIONS.
- Изменился годовой план → обновить `plan.json` и связи `plan` в карточках.

---

## 4. Каталог v1.0 — ID, названия, содержание

ID неизменны: на них держатся все ссылки. Названия — английские, как в приложении.

### 4.1. Главный экран: категории (`CardCategory`)
| cat | Плитка | Карточки |
|---|---|---|
| `jaundice` | Jaundice & Cholestasis | 1, 2, 3, 4, 5, 6, 29 |
| `labs` | Abnormal Liver Tests | 7, 8, 9, 10, 11, 12, 35 |
| `acute` | Acute Liver Illness | 13, 18, 22, 33 |
| `organomegaly` | Big Liver or Spleen | 14, 15 |
| `portal` | Portal Hypertension | 16, 17, 32 |
| `mass` | Mass, Ducts & Gallbladder | 19, 20, 21 |
| `disease` | Suspected Disease | 23, 24, 25, 26, 27, 28 |
| `special` | Special Populations | 30, 31, 34 |
| `ref` | Reference | A–G, about |

### 4.2. Карточки-алгоритмы

| № | id | Title | acu | Ages | Содержание (что обязательно покрыть) |
|---|---|---|---|---|---|
| 1 | `neo_jaundice` | Neonatal Jaundice: Conjugated or Not? | urg | neo, infant | Когда фракционировать (желтуха > 2 нед; > 3 нед на ГВ; ахолия/тёмная моча — в любом возрасте); пороги конъюгированного/прямого билирубина; «прямой» ≠ «конъюгированный»; физиологическая желтуха, желтуха грудного молока и гемолиз — когда это не к гепатологу |
| 2 | `chol_0_3m` | Cholestasis 0–3 Months | crit | neo, infant | **Флагман.** Первые 24 ч: сепсис/ИМП, галактоземия, гипотиреоз, пангипопитуитаризм, коагулопатия (витамин K). Исключить билиарную атрезию: УЗИ (triangular cord, желчный пузырь), ГГТ, MMP-7, HIDA, биопсия, интраоперационная холангиография — порядок и ценность. Окно Kasai: решение за дни |
| 3 | `chol_3_12m` | Cholestasis 3–12 Months | urg | infant | Поздняя атрезия, Алажиль, PFIC, α1-АТ, дефекты синтеза ЖК, NICCD; роль ГГТ, генетической панели, осмотра (лицо, сердце, позвонки, глаза) |
| 4 | `chol_older` | Cholestasis Beyond Infancy | urg | child, teen | Обструкция (камни, киста холедоха), ПСХ/ASC, АИГ, Вильсон, DILI, инфекции (EBV, HAV/HEV), позднее проявление PFIC/BRIC; когда MRCP, когда биопсия |
| 5 | `chol_low_ggt` | Low-GGT Cholestasis | urg | все | PFIC1/2, TJP2, MYO5B, дефекты синтеза ЖК, ARC; сывороточные ЖК как разделитель (высокие → транспорт; низкие → синтез → холевая кислота) |
| 6 | `unconj_bili` | Unconjugated Hyperbilirubinemia | rt | infant, child, teen | Гемолиз против нарушения конъюгации; Жильбер, Криглер–Найяр I/II; когда генетика UGT1A1 |
| 7 | `alt_elevated` | Elevated Transaminases | rt | все | Повторить и подтвердить; ВГН АЛТ по SAFETY (22 Ед/л у девочек / 26 у мальчиков) против лабораторной нормы. По возрасту: младенец (метаболика, CMV, α1-АТ, мышцы); 2–10 лет (вирусы, целиакия, АИГ, Вильсон с 3 лет, α1-АТ, лекарства, мышцы); подросток (MASLD, лекарства/добавки/алкоголь, АИГ, Вильсон, HBV/HCV, EBV). Обследование 1-го уровня → 2-го → биопсия; правило 3–6 месяцев |
| 8 | `ast_isolated` | Isolated AST Elevation | rt | все | Мышцы (КФК; миопатия Дюшенна/Беккера — ловушка с биопсией печени), гемолиз, макро-АСТ, гипотиреоз |
| 9 | `alt_over_1000` | Transaminases Over 1000 | crit | все | Ишемия/шок, парацетамол, острые вирусные гепатиты, АИГ, Вильсон, HSV у новорождённого, метаболический криз; сразу МНО, глюкоза, энцефалопатия → это уже ОПН? |
| 10 | `alp_isolated` | Isolated ALP Elevation | ref | все | Возрастные нормы (рост, пубертат), транзиторная гиперфосфатаземия, рахит, кость или печень (ГГТ, изоферменты) |
| 11 | `ggt_isolated` | Isolated GGT Elevation | rt | все | Лекарства (противоэпилептические), ранняя холангиопатия (ПСХ, Алажиль), MASLD, нормы новорождённых |
| 12 | `inr_prolonged` | Prolonged INR | urg | все | Пробная доза витамина K: дефицит или синтетическая недостаточность; факторы V/VII/VIII; ДВС; сбалансированный гемостаз |
| 13 | `palf` | Pediatric Acute Liver Failure | crit | все | Определение PALF (МНО ≥ 1,5 с энцефалопатией или ≥ 2,0 без неё, без коррекции витамином K). Причины по возрасту: новорождённый (GALD, HSV/энтеровирусы, HLH, митохондриальные, галактоземия, тирозинемия); младенец (метаболика, HFI, вирусы, ошибка дозы парацетамола); ребёнок/подросток (парацетамол, Вильсон, АИГ, вирусы, DILI; ~30–50% неясной этиологии). Панель первого дня; когда звонить в центр трансплантации |
| 14 | `hepatomegaly` | Hepatomegaly | rt | все | Застой, накопление, инфильтрация, воспаление; + гипогликемия → GSD; + гиперлипидемия → LAL-D; + спленомегалия → накопительные болезни / ПГ |
| 15 | `splenomegaly_ph` | Splenomegaly & Portal Hypertension | urg | все | EHPVO (нормальные пробы!) против цирроза и синусоидальных причин; допплер, эластография печени и селезёнки, ЭГДС |
| 16 | `varix_bleed` | Suspected Variceal Bleed | crit | все | Варикоз против других причин; первичная оценка и стабилизация до эндоскопии |
| 17 | `ascites` | Ascites | urg | все | Диагностический парацентез, SAAG, печёночный или нет, СБП |
| 18 | `enceph_nh3` | Encephalopathy & Hyperammonemia | crit | все | У ребёнка с болезнью печени (провокаторы) и без неё (нарушения цикла мочевины, органические ацидурии, NICCD) |
| 19 | `liver_mass` | Liver Mass | urg | все | < 1 года: гемангиома, мезенхимальная гамартома, гепатобластома, метастазы нейробластомы; 1–5 лет: гепатобластома; > 5 лет: ГЦК (вкл. фиброламеллярную), ФНГ, аденома. АФП (нормы младенцев!), визуализация, когда биопсия |
| 20 | `duct_dilation` | Bile Duct Dilation & Cysts | urg | все | Киста холедоха (Todani), болезнь Кароли, ARPKD/врождённый фиброз печени |
| 21 | `gallbladder` | Gallbladder & Gallstones | rt | все | ЖКБ (гемолиз, ПП, ожирение, цефтриаксон), сладж, холецистит |
| 22 | `acute_hepatitis` | Acute Hepatitis, Unknown Cause | urg | все | HAV/HBV/HCV/HEV/EBV/CMV/аденовирус, АИГ, Вильсон, DILI, целиакия — панель за один забор |
| 23 | `wilson` | Suspected Wilson Disease | urg | child, teen | Кого проверять; церулоплазмин, суточная медь мочи, кольца К–Ф, шкала Лейпцига, ATP7B; острая форма (Кумбс-отрицательный гемолиз, низкая ЩФ) |
| 24 | `aih` | Suspected Autoimmune Hepatitis | urg | child, teen | ANA, SMA, anti-LKM1, anti-SLA, IgG; критерии ESPGHAN против упрощённых IAIHG; ASC/перекрёст с ПСХ |
| 25 | `masld` | Suspected MASLD | rt | child, teen | Скрининг АЛТ с 10 лет при ожирении/факторах риска (AASLD 2025; до 10 лет — по рискам, D-2026-12-27-2); что исключить до диагноза; УЗИ и эластография; номенклатура 2023 |
| 26 | `dili` | Suspected Drug-Induced Liver Injury | urg | все | R-ratio, RUCAM/RECAM, LiverTox, добавки и спортивное питание у подростков |
| 27 | `hbv_hcv` | Positive HBV or HCV Test | rt | все | Перинатальный HCV (РНК в 2–6 мес, CDC 2023), фазы HBV у детей, кого лечить |
| 28 | `aatd` | Alpha-1 Antitrypsin Deficiency | rt | все | Уровень + фенотип/генотип (PiZZ); почему один уровень ненадёжен |
| 29 | `chol_preterm_pn` | Cholestasis in Preterm or PN-Fed Infants | urg | neo, infant | PNAC/IFALD против атрезии у недоношенного; сепсис, NEC, хирургия |
| 30 | `systemic` | Liver in Systemic Disease | rt | все | Целиакия, ВЗК (→ ПСХ), сердечная недостаточность и Фонтен, сепсис-холестаз, HLH, муковисцидоз, щитовидная железа |
| 31 | `onc_hsct` | Liver After Chemo or HSCT | urg | все | SOS/VOD (детские критерии EBMT 2018), GVHD, DILI, инфекции, перегрузка железом |
| 32 | `hps_poph` | Hypoxemia in Liver Disease (HPS/POPH) | urg | все | Пульсоксиметрия, контрастная эхо, портопульмональная гипертензия |
| 33 | `kasai_fever` | Fever After Kasai | crit | infant, child | Холангит: критерии, посевы, эмпирическая терапия |
| 34 | `post_lt` | Abnormal Tests After Liver Transplant | crit | все | По срокам: тромбоз печёночной артерии (!), отторжение, билиарные стриктуры, CMV/EBV/PTLD, рецидив, DILI |
| 35 | `ferritin_high` | High Ferritin | rt | все | Воспаление против HLH против перегрузки (трансфузии) против гемохроматоза |

### 4.3. Справочные карточки (`cat: ref`)
| | id | Title | Содержание |
|---|---|---|---|
| A | `ref_norms` | Age-Based Liver Test Norms | АЛТ/АСТ/ГГТ/ЩФ/билирубин/АФП/аммиак по возрасту и полу — из `labs.json` |
| B | `ref_imaging` | Which Imaging When | УЗИ/допплер → MRCP → HIDA → КТ/МРТ; ограничения у младенцев; радиация |
| C | `ref_biopsy` | Liver Biopsy | Показания, доступы, осложнения, что просить у патолога (окраски, ИГХ, ЭМ, замороженный материал) |
| D | `ref_elasto` | Elastography & Fibrosis Scores | TE/SWE/MRE, педиатрические пороги, что искажает; APRI/GPR |
| E | `ref_genetics` | Genetic Testing | Панель или экзом/геном; трио; VUS; когда лечить, не дожидаясь результата |
| F | `ref_metabolic` | Metabolic Workup in One Draw | Что взять до инфузий, кормления и трансфузии |
| G | `ref_calcs` | Calculators & Scores | Хаб всех калькуляторов с формулами и источниками |
| — | `about` | About HepReference | Дисклеймер, как пользоваться (уже есть) |

### 4.4. Калькуляторы

| id | Название | Реализация | Используют |
|---|---|---|---|
| `c_conj_bili` | Conjugated bilirubin: cholestasis? | numeric (Swift) | 1, 2, 6, 29 |
| `c_kasai_clock` | Age in days & Kasai window (30/45/60 d) | numeric | 2, 3 |
| `c_uln` | ALT/AST/GGT × ULN for age & sex (из `labs.json`) | numeric | 7, 8, 9, 10, 11, 25 |
| `c_rratio` | R-ratio: injury pattern | numeric | 7, 9, 22, 26 |
| `c_vitamins` | Fat-soluble vitamin dosing in cholestasis | numeric | 2, 3, 4, 5, 29 |
| `c_vitk_inr` | INR response to vitamin K | chip_screen | 12, 13 |
| `c_palf` | PALF criteria & transplant-center referral | chip_screen (checklist_any) | 9, 12, 13, 18, 22, 23 |
| `c_peld_meld` | PELD-Cr / MELD 3.0 | numeric | 13, 15, 34 |
| `c_leipzig` | Leipzig score (Wilson) | score_calc | 9, 13, 22, 23 |
| `c_aih` | AIH criteria (simplified IAIHG + ESPGHAN pediatric) | score_calc | 22, 24 |
| `c_rucam` | RUCAM / RECAM | score_calc | 22, 26 |
| `c_apri_gpr` | APRI & GGT-to-platelet ratio | numeric | 15, 25, D |
| `nac` | Acetaminophen: 21-h IV NAC dosing | numeric (уже есть) | 9, 13 |

Формулы калькуляторов — **только из первоисточника**, с эталонными примерами в тестах. PELD-Cr и MELD 3.0 — сверить с актуальной политикой OPTN.

### 4.5. Карта связей
`→` — ссылки из исходов алгоритма (`link_card_id`); calc — калькуляторы (`link_calc_id`/блоки); ref — справки; plan — блоки годового плана.

| № | → next | calc | ref | plan |
|---|---|---|---|---|
| 1 | 2, 6, 29 | c_conj_bili | A | 1, 2 |
| 2 | 5, 12, 13, 29, 30 | c_conj_bili, c_kasai_clock, c_vitamins | A, B, C, E, F | 2, 3 |
| 3 | 5, 28, 14, 12 | c_kasai_clock, c_vitamins | B, C, E | 2, 4, 5, 6 |
| 4 | 20, 21, 23, 24, 26, 30 | c_vitamins | B, C | 7, 8, 9, 13, 18 |
| 5 | 3, 4 | c_vitamins | E, F | 2, 5 |
| 6 | 1, 21 | c_conj_bili | A, E | 1 |
| 7 | 8, 9, 22, 23, 24, 25, 26, 27, 28, 30 | c_uln, c_rratio | A, D | 1, 7, 8, 11, 13, 16, 25 |
| 8 | 7, 30 | c_uln | A | 1 |
| 9 | 13, 22, 23, 24, 26 | c_rratio, c_palf, c_leipzig, nac | A | 11, 12, 13 |
| 10 | 4, 11 | c_uln | A | 1 |
| 11 | 4, 20, 26 | c_uln | A | 1, 9 |
| 12 | 13, 2 | c_vitk_inr, c_palf | A | 1, 12 |
| 13 | 9, 18, 23, 24, 26, 30 | c_palf, c_peld_meld, c_leipzig, nac | A, E, F | 7, 12, 17 |
| 14 | 15, 19, 30, 35 | — | B, C, F | 14, 17, 20, 25 |
| 15 | 16, 17, 32 | c_apri_gpr, c_peld_meld | B, D | 14, 20 |
| 16 | 15, 13 | — | — | 14 |
| 17 | 15, 13 | — | B | 15 |
| 18 | 13, 30 | c_palf | F | 12, 15, 17 |
| 19 | 14 | — | B, C | 21 |
| 20 | 4, 21 | — | B | 18 |
| 21 | 4, 6, 20 | — | B | 19 |
| 22 | 9, 13, 23, 24, 26, 27 | c_rratio, c_leipzig, c_aih, c_rucam | A | 8, 10, 11, 13 |
| 23 | 13, 24 | c_leipzig | E | 7 |
| 24 | 11, 20, 23 | c_aih | C | 8, 9 |
| 25 | 7, 23 | c_uln, c_apri_gpr | B, D | 16 |
| 26 | 9, 13 | c_rratio, c_rucam | — | 13 |
| 27 | 22 | — | D | 10, 11 |
| 28 | 3, 15 | — | E | 6 |
| 29 | 2, 21 | c_conj_bili, c_vitamins | F | 2, 19 |
| 30 | 4, 7, 24, 31 | — | — | 18, 20, 25 |
| 31 | 26, 35, 14 | — | B | 20, 25 |
| 32 | 15 | — | B | 3, 14 |
| 33 | 2, 15 | — | B | 3 |
| 34 | 26, 27, 33 | c_peld_meld | B, C | 22, 23, 24 |
| 35 | 13, 18, 31 | — | C | 12, 25 |

Ссылка на карточку, которой ещё нет, **не добавляется** (тесты запрещают битые ссылки). Её вписывают в тот день, когда целевая карточка появилась: такая задача есть в каждом контентном промпте.

### 4.6. Сквозные сценарии (приёмочные тесты релизов)
1. **Ночной звонок:** «5 недель, желтуха, светлый стул» → 2 → (МНО 2,4) → 12 → назад в 2 → `workup` → `c_kasai_clock` → ветка «высокая ГГТ, triangular cord» → «Call pediatric surgery today».
2. **Амбулаторно:** «14 лет, ожирение, АЛТ 78» → 7 → возраст teen → `c_uln` → панель 1-го уровня → 25 → `c_apri_gpr`, ref D → «Don't miss: Wilson» → 23.
3. **Звонок из ED:** «2 года, сонливость, МНО 3,0, АЛТ 4000» → 13 → `c_palf` → «Call transplant center now» → ref F → `nac` → `c_peld_meld`.

Каждый сценарий — автоматический тест `ScenarioTests` (проход по ссылкам) и ручная проверка на устройстве.

---

## 5. Форматы контента

### 5.1. Карточка (`Content/Cards/<id>.json`)
Текущие поля движка + расширения (появляются в день 2; до этого — только текущие):
```json
{
  "id": "chol_0_3m",
  "title": "Cholestasis 0–3 Months",
  "code": "NASPGHAN/ESPGHAN 2017 · AAP 2022",
  "cat": "jaundice",
  "acu": "crit",
  "tags": ["cholestasis", "biliary atresia", "kasai", "conjugated bilirubin", "acholic stool"],
  "ages": ["neo", "infant"],
  "entry": "symptom",
  "guidelines": ["naspghan_espghan_2017_nc", "aap_2022_hyperbili"],
  "plan": [{"block": 2, "days": [1, 3]}, {"block": 3, "days": [3, 4]}],
  "related": ["chol_3_12m", "chol_low_ggt"],
  "status": "draft",
  "blocks": [ ... ]
}
```
- `code` — короткая строка источников под заголовком (subtitle).
- `acu`: `crit` (действовать сейчас) / `urg` (сегодня) / `rt` (плановая) / `ref` (справка).
- `ages`: `neo` (0–28 дн) / `infant` (1–12 мес) / `child` (1–10 лет) / `teen` (11–18 лет).
- `entry`: `lab` / `symptom` / `situation` / `disease` / `reference`.
- `status`: `draft` → `reviewed` (проверено на устройстве) → `approved` (только автор и только если сам захочет; ничего не блокирует). Заменяет устаревшие `done`/`reviewed`.
- Каждая карточка добавляется и в `manifest.json` (`{"id","cat","section"}`) — тест сверяет их один к одному.

### 5.2. Блоки (`"t"`)
**Существующие:** `note` (`k`: crit/warn/info), `list` (строки или `{t, sub}`), `dose`, `branch` (`opts: [{if, then}]`), `kv` (`rows: [[k, v]]`), `table` (`head`, `rows`), `text`, `chip_screen` (`calc_id`), `pathway` (`path_id`), `score_calc` (`calc_id`), `numeric_calc` (`calc_id`, `label`).
Разметка в тексте: `[m]1-800-222-1222[/m]` — кликабельный телефон.

**Новые (дни 6–10), схемы фиксированы:**
```json
{"t": "age_switch", "h": "Age", "options": [
  {"age": "neo", "label": "0–28 d", "path_id": "chol_0_3m_neo"},
  {"age": "infant", "label": "1–3 mo", "path_id": "chol_0_3m_infant"}]}

{"t": "workup", "h": "First contact", "groups": [
  {"label": "Blood — today", "items": ["Fractionated bilirubin (total + conjugated)", "GGT, ALT, AST, ALP", "INR"]},
  {"label": "Imaging", "items": ["Fasting abdominal ultrasound with Doppler"]}]}

{"t": "lab_norms", "h": "Norms for age", "analytes": ["alt", "ggt", "alp"]}

{"t": "pearls", "items": [
  {"k": "pearl", "text": "A normal-appearing gallbladder does not exclude biliary atresia."},
  {"k": "pitfall", "text": "Isolated high AST: check CK before any liver biopsy."}]}

{"t": "guideline_compare", "h": "Guidelines", "rows": [
  {"topic": "Routine MMP-7", "positions": {"naspghan_espghan_2017_nc": "Not addressed", "…": "…"},
   "verdict": "differs", "note": "Why it matters clinically"}]}

{"t": "case", "case_ids": ["chol_0_3m_c1", "chol_0_3m_c2"]}
```
`verdict`: `aligned` / `differs` / `material` (меняет тактику) / `gap` (руководства нет) — цвета по §12.2.

### 5.3. Алгоритм-ключ (`Content/Keys/<id>.json`) — основной формат
```json
{"id": "kasai_fever", "start": "sick", "steps": [
  {"id": "sick", "h": "Is the child sick?", "notes": [{"k": "crit", "text": "…"}],
   "hint": "Several fit? Take the top one, and act on every line that fits.",
   "options": [
     {"label": "…", "out": {"kind": "picu", "text": "Emergency department now: …", "link_card_id": "…", "link_label": "…"}},
     {"label": "Well — none of these", "next": "fever"}]}]}
```
- Шаг: `id`, `h` — **один вопрос** шага, понятный сам по себе и в свёрнутом виде («Prolonged unconjugated jaundice — which fits?»), оканчивается «?»; отдельного `q` нет (F-2027-01-01-2, шлюз `testEveryKeyStepIsOneQuestion`); `notes?` (`{k, text, link_*?}` — что знать до выбора), `hint?`, `options`. На экране: номер и вопрос → заметки и назначения → подсказка → ответы; условие, срок или порядок действий не теряются — остаются в вопросе или уходят в заметку шага. Ответ: `label` + `next` (следующий шаг) и/или `out` (исход: `kind` = dc/step/floor/picu, `text`, `notes?`, `link_card_id?`/`link_calc_id?`, `link_label?`); `age` у ответов стартового шага — выбор возраста.
- **Назначения и заметки в ключе** (F-2026-12-12-1…3, D-2026-12-13-2): у шага и у `out` — необязательное `orders` (`[{label, items}]`, схема групп `workup`; в приложении — свёрнутое «Orders · N» с Copy и сводка «Orders so far» по пройденному пути). `notes[].k`: `crit`/`warn`/`info` — плашки; `dontmiss` — «не пропустить» (цвет `urg`); `pitfall` — ловушка, видна всегда; `pearl` — жемчужина, свёрнута под «Pearls · N». Карточка, у которой First contact, Don't miss и Pearls перенесены в ключ, хранит их старый текст в `HepReferenceTests/FoldedSectionsFixture.swift` (тест сохранности `FoldedSectionsTests`); только такие карточки могут быть без этих блоков. Перенесены: ast_isolated, alt_elevated, alp_isolated, ggt_isolated, inr_prolonged, unconj_bili, neo_jaundice; остальные 3 (chol_0_3m, chol_preterm_pn, kasai_fever) — задача бэклога.
- Ключ на карточке: блок `{"t": "key", "h": "Algorithm", "key_id": "<id>"}`. Проверки — `DecisionKey.faults` и `ContentIntegrityTests` (достижимость, нет тупиков, ссылки, «sick»-шаг первым).

### 5.3a. Старый алгоритм (`Content/Pathways/<id>.json`) — формат спит
Ни одна карточка его не использует: откат удалён на аудите v0.2 (D-2026-12-25-1), папки `Pathways/` нет. Движок (модели, виды, декодирование) оставлен; новые пути не создаются.
`{"id": "...", "children": [PathwayNode]}`. Узлы (`"t"`):
- `section` (`h`, `children`) — именованный раздел;
- `box` (`style`: plain/info/warn/crit) — цветная рамка;
- `group` (`label`) — подзаголовок группы;
- `arm` (`kind`: mild/mod/sev/floor, `tag`, `rx?`) — цветная ветка решения;
- `out` (`cond?`, `pill`/`pills` `{kind: dc/step/floor/picu, text}` **или** `subtext`, `cond_bold?`, `link_calc_id?`, `link_label?`) — исход;
- `row` (`label?`, `text`, `bullet?`, `link_calc_id?`, `link_label?`) — строка;
- `nest`, `col` — вложенность и группировка; `table` (`head`, `rows`).
- **С дня 4:** `link_card_id` у `out` и `row` — переход на другую карточку.

Метки `pill.kind` в гепатологии: `dc` = Outpatient follow-up, `step` = Same-day workup, `floor` = Admit, `picu` = PICU / transplant center. Подписи задаются в `text`.

### 5.4. Калькуляторы
- **chip_screen** (`Content/Calculators/<id>.json`): `rows: [{tag?, items: [{key, label}], exclusive?, gridColumns?}]` + `rule` одного вида: `checklist_any` (`tiers[{band, keys, text}]`, `noneBand`, `noneText`), `chip_score` (`points`, `bands[{min_score, band, text}]`), `chip_count` (`thresholds[{min_count…}]`, `special_key?`), `chip_tier` (`tiers[{key, items, band, text}]`, `override?`) или `named` (`rule_id` → Swift-правило в `ChipScreen.verdictRule`). В тексте вердикта: `{n}` — число, `{s}` — окончание множественного числа. `band`: hi/mid/lo.
- **score_calc** (`Content/ScoreCalcs/<id>.json`): `max_score`, `dimensions[{key, label, scored?, default?, options[{value, label}] | conditional_options}]`, `bands[{min, band, label, tier}]` (по убыванию `min`), `show_score?`.
- **numeric** (Swift): `Calculators/<Name>Calc.swift` — чистая функция; `Views/Calculators/<Name>CalcView.swift` — экран; регистрация id в `Calculators/NumericCalcRegistry.swift`. Других мест для регистрации нет.

### 5.5. Реестры (`Content/Registry/`, с дня 3)
```json
// guidelines.json
[{"id": "naspghan_espghan_2017_nc", "title": "Guideline for the Evaluation of Cholestatic Jaundice in Infants",
  "society": "NASPGHAN/ESPGHAN", "year": 2017, "citation": "Fawaz R et al. JPGN 2017;64:154-168",
  "url": "https://…", "checked": "2026-10", "supersedes": null}]

// labs.json
[{"id": "alt", "name": "ALT", "unit": "U/L", "bands": [
  {"age": "child", "sex": "F", "high": 22, "source": "safety_2010"},
  {"age": "child", "sex": "M", "high": 26, "source": "safety_2010"}]}]
// low/sex необязательны; age — значение ages или более узкая полоса; source — id из guidelines.json

// plan.json  (из sources/reading-final/Hepatology_Year_Plan.docx)
[{"block": 2, "title": "Neonatal cholestasis: approach", "start": "2026-10-12",
  "days": [{"day": 1, "topic": "Epidemiology and definitions", "cards": ["neo_jaundice", "chol_0_3m"], "lesson": "2026-10-12"}]}]
// lesson — дата появления урока в reading-final; ставит `tools/sync_sources.py --done` (или `--plan`), руками не править

// cases.json
[{"id": "chol_0_3m_c1", "card": "chol_0_3m", "stem": "…", "question": "…", "answer": "…", "teaching": "…"}]

// synonyms.json
{"biliary atresia": ["BA", "kasai", "атрезия"], "cholestasis": ["conjugated hyperbilirubinemia", "холестаз"]}
```
Один источник истины: нормы — только в `labs.json`, руководства — только в `guidelines.json`. Карточки ссылаются на них по id и не дублируют.

---

## 6. Правила написания контента

**Язык и стиль**
- Американский английский, императив, коротко: «Check INR before biopsy», а не «It is recommended that…».
- Единицы — US conventional: билирубин mg/dL, ферменты U/L, аммиак µmol/L; дозы в mg/kg с максимумом.
- Одна строка — один факт или одно действие. Без абзацев в Duty-слое.
- Аббревиатуру раскрывать при первом употреблении на карточке; дальше можно сокращать.

**Клиническая точность**
- Каждое пороговое значение, доза и критерий — из руководства или первоисточника, записанного в `guidelines.json`.
- Перед работой с карточкой: **проверить в интернете, нет ли более новой версии руководства** (общество, год, «update», «practice guidance»). Записать дату проверки в `checked`.
- Если руководства расходятся, это блок `guideline_compare`, а не выбор молча.
- Если данных нет или они слабые, так и писать: «Expert opinion», «Limited pediatric data».
- Местные протоколы, телефоны и названия больниц не добавлять.
- Сомнительное не угадывать. В черновике — `TODO(verify): …`; до публикации каждое `TODO(verify)` закрывается источником, а если надёжного источника нет — число не публикуется («Limited data» или пункт опускается). Решение — в DECISIONS.
- **Иерархия доказательств** для самостоятельных решений: свежее совместное руководство (NASPGHAN/ESPGHAN, AASLD/EASL) > руководство одного общества > крупное проспективное исследование или регистр > систематический обзор > нарративный обзор > урок автора как интерпретация. При равной силе — более свежее и более педиатрическое.

**Источники контента (по приоритету)**
1. Уроки автора: `sources/reading-final/hepatology/BB-DD_*` — дек (`.pptx`) и текст главы (`_audio.pdf`). Извлечь: `python3 tools/sync_sources.py --extract BB-DD` (или `--extract BB-` для всего блока), читать `sources/extracted/`.
2. `drafts/<card_id>.md` → раздел `## Inbox` (накоплено ежедневной синхронизацией).
3. Конспекты полных текстов `library/notes/<id>.md` (§6a) — смотреть **до** поиска в интернете.
4. Актуальные руководства и первоисточники из интернета (сайты обществ, PubMed, журналы).
5. Опорные источники по блокам — в годовом плане (точка старта, не окончательный список).

### 6a. Библиотека полных текстов (`library/`)

Репозиторий публичный, облачный прогон не видит платных статей, а PDF нельзя коммитить. Поэтому недостающие полные тексты приносит автор, а команда работает по конспектам. Подробно — `library/README.md`; команды — `python3 tools/library.py`.

- **Когда заносить в `catalog.json` (`wanted`):** полный текст нужен для числа, критерия или формулировки (`TODO(verify)`, «полный текст недоступен», строка guideline_compare), документ точно определён (DOI), а свободного текста нет: проверены PMC/Europe PMC, сайт журнала и общества, рукопись автора. Сначала `python3 tools/library.py oa-check`. Поля: `priority` 1 — блокирует задачу ближайших 2 недель или опубликованная строка под сомнением, 2 — проверка уже опубликованного или карточки ближайших блоков, 3 — уточнения; `need` — **конкретно что искать** (по-русски, для автора); `for` — карточки, задачи, id решений. Затем `render`. Решение «число не публикуем до полного текста» в DECISIONS ссылается на id из каталога.
- **Получено (`received`) → конспект (`noted`)** — только на Mac автора, навык `/library` (`.claude/skills/library/`). Облачный прогон этот шаг не выполняет.
- **Конспект → карточки (`applied`)** — облачный прогон, конвейер §7 с ревью. Конспект — источник уровня полного текста: на него можно ссылаться так же, как на прочитанный документ (в `guidelines.json` ставится обычная ссылка на документ).
- **Авторское право:** в `notes/` только факты своими словами и числа со страницами; не больше одной короткой цитаты на пункт; таблицы не копировать целиком. PDF и извлечённый текст в git никогда не попадают.
- Неактуальное — `set <id> dropped` с причиной. `check` (в CI) следит за согласованностью и свежестью WANTED.md.

---

## 7. Конвейер одной карточки

1. **Исследование:** перечитать §4 (содержание и связи); извлечь и прочитать **все уроки блоков из колонки plan** (§4.5) и `## Inbox` черновика; проверить актуальность руководств; посмотреть конспекты в `library/notes/`. Нужный полный текст закрыт — запись в `library/catalog.json` (§6a).
   Собрана новая карточка → связать с ней фразы для родителей (`links` в `epic/registry.json`) и пересмотреть их.
2. **Черновик** `drafts/<id>.md` по анатомии §3.3: все разделы (алгоритм — сразу ключом, §5.3), источники, `TODO(verify)`.
3. **JSON:** карточка + алгоритм(ы) + запись в `manifest.json` + реестры (руководства, нормы, случаи, синонимы).
4. **Связи:** исходящие ссылки на уже существующие карточки и калькуляторы; **обратно** — вписать ссылки на новую карточку в уже существующие карточки, которые по §4.5 должны на неё вести.
5. **Тесты:** `TEST SUCCEEDED`. `tools/test.sh` заодно пересобирает `print/` — коммитить вместе с карточкой.
   **Таблица для ревью (`print/tables/`, D-2026-12-17-3):** автор читает и комментирует карточки по ней. Новый или переписанный пункт Why, Guidelines, Test yourself (и First contact / Don't miss / Pearls, пока они вне ключа) → строка в `tools/print_tables_map.json`: шаг и ответ ключа, где этот текст нужен для решения. Предупреждений «not placed» и «map entry matches nothing» после прогона быть не должно. Фидбек автора вида «3c, Why: …» — это номер шага и буква ответа из таблицы.
6. **Проверка на симуляторе:** снимок, читаемость, тёмная тема → `status: reviewed`.
7. **Независимое ревью** субагентами (клинический рецензент, код-ревьюер) по automation/DAILY_RUN.md; `approved` — только если автор сам поставит.

---

## 8. Код

- Стиль кода — как в существующем движке: `Decodable`-модели с `CodingKeys` в snake_case, `@Observable` для состояния, токены `Spacing`/`Radius`/`.hep*`-шрифты, компоненты `SectionCard`, `CollapsibleSection`, `SelectableChip`, `Badge`.
- Новые поля в моделях — **необязательные** (`decodeIfPresent`), чтобы старый контент продолжал декодироваться.
- Каждый новый тип блока: `case` в `Block.swift` + View в `Views/Blocks/` + ветка в `BlockView` + тест декодирования.
- Каждый калькулятор: чистая функция + тесты на эталонных примерах из первоисточника + показ формулы и источника в интерфейсе.
- `ContentIntegrityTests` — шлюз релиза: его расширяют, но никогда не ослабляют.
- Без сторонних зависимостей.

---

## 9. Ежедневный ритуал (для Claude)

Каждый день, независимо от промпта:
0. **Синхронизация уроков (обязательно, каждый день, первым делом):**
   - `python3 tools/sync_sources.py` — подтягивает reading-final, показывает новые/изменённые уроки и извлекает их текст;
   - `NO NEW MATERIAL` → сразу к шагу 1;
   - есть новое → внести по правилам §3.4, тесты, `python3 tools/sync_sources.py --done`, коммит `Sync: BB-DD <topic>` и push. Только потом — задача дня;
   - пропущено несколько дней → обработать все накопившиеся уроки по порядку (скрипт покажет их все).
1. **Начало:** прочитать журнал внизу `BACKLOG.md` и убедиться, что предыдущий день закрыт (`TEST SUCCEEDED`, коммит). Если нет — сначала закончить его.
   **Проверка триггера:** если у дня указан триггер (урок `BB-14`), убедиться, что он есть в `sources/reading-final/hepatology/`. Нет урока — задачу не начинать, указать в отчёте, когда ожидается триггер. Приложение никогда не обгоняет обучение.
2. **Работа:** задача текущего дня **плюс минимум одна единица долга** — доработка из бэклога с пометкой «от уроков не зависит» или конспект `noted`, самое старое первым; суббота — день долга (правила «Долг» в automation/DAILY_RUN.md). Найденное за пределами этого — в отчёт как «предложение», а не в код.
3. **Конец:**
   - тесты зелёные;
   - для визуальных изменений — снимок с симулятора;
   - отметить `[x]` у задачи в `BACKLOG.md` и добавить строку в журнал: дата · что сделано · что отложено;
   - коммит: `Day NN: <кратко>` (английский) и `git push` в `origin main`;
   - отчёт `reports/YYYY-MM-DD.md` по-русски (формат — automation/DAILY_RUN.md, фаза 6); по воскресеньям — недельная сводка.

---

## 10. Темп и релизы: приложение идёт за обучением

**Принцип:** карточка собирается только после того, как пройден её **основной блок** годового плана (пришёл урок-синтез `BB-14`). Уроки последующих блоков обогащают уже готовые карточки через ежедневную синхронизацию и «Синтез блока». Работа над движком и функциями приложения от уроков не зависит и заполняет тихие блоки.

| Основной блок (триггер) | Карточки и калькуляторы |
|---|---|
| — (сразу) | Движок: дни 1–12 |
| 1 · инструментарий (01-14, уже есть) | A, B, C, D, E; 6, 7, 8, 10, 11, 12; c_uln, c_rratio, c_vitk_inr, c_apri_gpr, c_vitamins |
| 2 · неонатальный холестаз (02-14) | 1, 2, 29, F; c_conj_bili, c_kasai_clock; вкладка Study |
| 3 · атрезия (03-14) | 33; синтез → 2 |
| 4 · Алажиль (04-14) | синтез; избранное/недавние |
| 5 · PFIC (05-14) | 3, 5 |
| 6 · α1-АТ (06-14) | 28 |
| 7 · Вильсон (07-14) | 23; c_leipzig |
| 8 · АИГ (08-14) | 24; c_aih; режим Duty/Learn |
| 9 · ПСХ (09-14) | 4; синтез → 11, 24 |
| 10 · HBV/HDV (10-14) | синтез; вкладка Calculators + G; онбординг |
| 11 · HCV/HEV (11-14) | 27, 22 |
| 12 · ОПН (12-14) | 13, 9, 35; c_palf, c_peld_meld |
| 13 · DILI (13-14) | 26; c_rucam |
| 14 · ПГ (14-14) | 15, 16, 32 |
| 15 · цирроз (15-14) | 17, 18 |
| 16 · MASLD (16-14) | 25 |
| 17 · метаболика (17-14) | 14; синтез → F, 13, 18 |
| 18 · МВ/кисты (18-14) | 20 |
| 19 · ПП/ЖП (19-14) | 21; доступность |
| 20 · сосуды (20-14) | синтез → 15 |
| 21 · опухоли (21-14) | 19 |
| 22–24 · трансплантация (24-14) | 34 |
| 25 · системные (25-14) | 30, 31 |
| 26 · итог (26-14) | аудит, TestFlight |

| Релиз | После блока | Содержание | Критерий готовности |
|---|---|---|---|
| v0.1 | 2 | Движок, блоки 1–2: A–F, 1, 2, 6, 7, 8, 10, 11, 12, 29, вкладка Study | Сценарий 1 полностью |
| v0.2 | 6 | Младенческий холестаз целиком: 3, 5, 28, 33; избранное | Аудит этапа |
| v0.3 | 9 | 23, 24, 4; c_leipzig, c_aih; Duty/Learn | Аудит этапа |
| v0.4 | 13 | 27, 22, 13, 9, 35, 26; вкладка Calculators, онбординг | Сценарий 3 |
| v0.5 | 16 | 15, 16, 32, 17, 18, 25 | Сценарий 2 |
| v0.6 | 21 | 14, 20, 21, 19; доступность | Аудит этапа |
| v0.7 | 25 | 34, 30, 31 — все 35 + A–G | Все тесты целостности зелёные |
| v1.0 | 26 | Клинический аудит, подготовка TestFlight | Все карточки reviewed; инструкция для App Store Connect готова |

На главном экране показываются только полностью готовые разделы: никаких заглушек и битых ссылок.

---

## 11. Автономный режим

**Как устроено.** GitHub Actions (`.github/workflows/daily.yml`) каждый день в 07:41 UTC (02:41 Нью-Йорк зимой, 03:41 летом; запасные 10:23, 13:17 и 17:53 UTC — не ровный час и не часы пик GitHub, после ночного урока в reading-final) поднимает облачный Mac `macos-26` с Xcode 26, ставит инструменты, запускает Claude Code без участия человека с промптом `automation/DAILY_RUN.md` и отправляет результат в `main`. **От компьютера автора не зависит:** работает, даже когда Mac выключен. Авторизация — секрет репозитория `CLAUDE_CODE_OAUTH_TOKEN`. Лог каждого прогона хранится 30 дней в артефактах Actions; при сбое GitHub присылает письмо. Перед работой прогон проверяет доступ к Claude; итог каждого прогона виден в аннотациях запуска (notice/error), а «пустой» прогон без отчёта дня считается ошибкой. Кроме того, CI (`.github/workflows/ci.yml`) на каждый push собирает приложение, гоняет тесты, проверяет синхронизацию уроков и делает контрольный снимок экрана.

**Автоповтор, если нет Mac.** С 21.12.2026 GitHub часто не выделяет `macos-26`: задача `run` отменяется через 15 минут без единого шага («not acquired by Runner»), 24.12 так пропал день. Задача `retry` (Linux) в этом случае сама запускает новую попытку в режиме `auto`; цепочка останавливается, когда Mac получен, отчёт дня уже есть или в Нью-Йорке 22:00. Настоящие ошибки и ручная отмена не повторяются.

**Внешний запуск (основной).** Расписание GitHub ненадёжно: 30.11–01.12.2026 оно молча перестало срабатывать. Поэтому прогон в те же времена запускает и cron-job.org: `POST /repos/Andrey1Ermak/hepatology/actions/workflows/daily.yml/dispatches` с `{"ref":"main","inputs":{"mode":"auto"}}` (fine-grained токен только на этот репозиторий, Actions: read and write). `auto` = `normal`, но gate пропускает запуск, если отчёт дня уже есть, — дублей нет. Расписание GitHub остаётся запасным.

**Токен** `CLAUDE_CODE_OAUTH_TOKEN` (из `claude setup-token`) действует около года — обновить до **октября 2027**: новый токен → Settings → Secrets → Actions → заменить значение.

**Модель:** всё и всегда — только **Claude Opus 5.5** (`claude-opus-5-5`): основная сессия, субагенты-ревьюеры, проверка доступа, ручные прогоны. Закреплено в `.github/workflows/daily.yml` (`--model`, `ANTHROPIC_MODEL`, `CLAUDE_CODE_SUBAGENT_MODEL`) и `automation/run_daily.sh`. Другие модели не использовать.

**Процесс команды** (подробно — `automation/DAILY_RUN.md`): разведка → план дня по лестнице приоритетов → работа → независимое ревью субагентами (клинический рецензент, код-ревьюер) → тесты и снимки → коммит, push, отчёт. Объём пакета определяется ситуацией дня.

**Автор не участвует.** Все решения команда принимает сама; неочевидные — в `DECISIONS.md`. Автор раз в неделю читает `reports/weekly/`, а замечания пишет в Feedback (прямо на GitHub или локально) — следующий прогон исправит их патчем.

**Гарантии:**
- main всегда зелёный: недоделанное уходит в ветку `wip/YYYY-MM-DD`;
- приложение не обгоняет обучение (триггеры `BB-14`);
- ни одного опубликованного порога, дозы или критерия без источника;
- каждый день — отчёт `reports/YYYY-MM-DD.md`, по воскресеньям — `reports/weekly/`;
- внешние действия — только `git push` в `origin`; App Store Connect и TestFlight — только автор.

**Управление:**
- внеплановый прогон или пробный (`dry-run`): GitHub → Actions → *Daily autonomous run* → **Run workflow**;
- пауза: Actions → *Daily autonomous run* → **⋯ → Disable workflow** (и Enable, чтобы возобновить);
- локальный ручной прогон на Mac (по желанию): `automation/run_daily.sh --force` — сначала подтягивает свежий `main`.

---

## 12. Дизайн-система «Clinical Editorial»

**Источник стиля — презентации-уроки автора** (`sources/reading-final/hepatology/*.pptx`, эталонные кадры — `design/reference/`). Приложение должно выглядеть как продолжение этих уроков: строгий клинический журнал, тёмно-синие заголовки капслоком, пастельные карточки с цветной верхней полосой, вердикты руководств цветными плашками. Этот раздел — единственный источник дизайн-решений; всё старое (бирюзовый акцент, Space Grotesk) заменяется.

### 12.1. Шрифт
- **Avenir Next** (системный в iOS, лицензия не нужна) — во всём приложении. Ближайший доступный аналог Abadi из уроков (решение и сравнение — DECISIONS, `design/reference/font-comparison.png`).
- Abadi не встраивается: облачный шрифт Office, лицензия только для Office. Gill Sans отклонён: «1» неотличима от «I» — опасно для доз.
- Роли (все через `relativeTo:` — Dynamic Type обязателен):

| Роль | Начертание | Где |
|---|---|---|
| `hepTitle` | Avenir Next **Heavy**, КАПСЛОК, трекинг +0.5 | Заголовок карточки, заголовки экранов |
| `hepKicker` | Avenir Next **Bold**, КАПСЛОК, мелкий, трекинг +1 | Надзаголовок (категория/раздел) |
| `hepSubtitle` | Avenir Next *Italic* | Строка источников под заголовком, подписи |
| `hepSectionHeading` | Avenir Next **Bold** | Заголовки блоков/карточек-секций |
| `hepBody` | Avenir Next Regular | Основной текст |
| `hepTakeaway` | Avenir Next ***Bold Italic*** | Итоговая строка блока («take-home»), как в уроках |
| `hepCitation` | Avenir Next *Italic*, мелкий, серый | Источники внизу блока |
| `hepMetric` | Avenir Next **Bold**, моноширинные цифры (`.monospacedDigit()`) | Числа, пороги, дозы, результаты калькуляторов |
| `hepTag` | Avenir Next **Bold**, КАПСЛОК, мелкий | Бейджи, вердикты, pill |
| `hepBodyEmphasis` | Avenir Next **DemiBold** | Заголовок пункта списка с подпунктами |
| `hepCaptionBold` | Avenir Next **Bold**, мелкий | Первая колонка таблицы |
| `hepIconSmall` / `hepIconMedium` / `hepIconLarge` | Системный (SF Symbols), caption2 / subheadline semibold / title2 | Только глифы-иконки: стрелка исхода, значок вердикта, «×» закрытия калькулятора |

### 12.2. Цвета (точные значения из уроков; тёмная тема — подобранные пары)

| Токен | Светлая | Тёмная | Назначение |
|---|---|---|---|
| `ink` | `#1A1A1A` | `#ECEEF1` | Основной текст |
| `navy` (brandAccent) | `#1B355E` | `#9DB7DE` | Заголовки, акцент, навигация, шапки таблиц |
| `blue` | `#2E5A88` | `#8FB0DA` | Надзаголовки, ссылки, вторичный акцент |
| `maroon` | `#8C1C1C` | `#D88A8A` | Бейдж с римским номером раздела |
| `muted` | `#555555` | `#A3A8AE` | Подзаголовки, подписи, источники |
| `surface` | `#F2F2F2` | `#1E2227` | Зебра таблиц, нейтральные карточки, статы |
| `background` | `#FFFFFF` | `#121417` | Фон экранов |
| `crit` / `critTint` | `#B22222` / `#F6D2D2` | `#E06666` / `#3A1F21` | Красные флаги, «звонить сейчас», вердикт MATERIAL |
| `urg` / `urgTint` | `#D97A0B` / `#FBEFBE` | `#F0A04B` / `#3A2F17` | Срочно сегодня, вердикт DIFFERS |
| `ok` / `okTint` | `#1E7A33` / `#CDE7CF` | `#5CB874` / `#1C3323` | Плановое/безопасное, вердикт ALIGNED |
| `info` / `infoTint` | `#1B355E` / `#DCE6F1` | `#9DB7DE` / `#1C2A3F` | Справка, определения, нейтральные карточки |
| `gap` | `#8A939B` | `#8A939B` | Вердикт GAP, неактивное |
| `launchBackground` | `#1B355E` | `#1B355E` | Фон launch screen: navy в обеих темах (белый «HEP» на нём) |
| `card` | `#FFFFFF` | `#1A1E23` | Приподнятая карточка на фоне экрана (плитки, поле поиска) |
| `onSolid` | `#FFFFFF` | `#121417` | Текст на насыщенной заливке (crit, ok, info, navy, maroon) |
| `onBright` | `#1A1A1A` | `#121417` | Текст на заливках `urg` и `gap` (с белым ≈ 3:1 — ниже порога) |
| `rule` | `#D4D7DB` | `#3A4048` | Тонкие линии: обводка полей ввода и неактивных чипов, линии дерева алгоритма вне ветки |
| `scrim` | `#000000` α 0.4 | `#000000` α 0.6 | Затемнение под модальным калькулятором |
| `shadow` | `#141A22` | `#000000` | Цвет мягкой тени блоков (прозрачность слоёв — в `Elevation.swift`) |

В тёмной теме насыщенные заливки светлые, поэтому текст на них тёмный (`onSolid`); пары «текст/фон» и контраст проверяет `DesignSystemTests`. В Swift токены — `Color.hep*` и `Tier.solid/tint/onSolid` (`DesignSystem.swift`).

Соответствие уровням срочности: `crit`→crit, `urg`→urg, `rt`→ok, `ref`→info. Вердикты `guideline_compare`: ALIGNED ok, DIFFERS urg, MATERIAL crit, GAP gap — **ровно как в уроках** (добавить значение `gap` в схему вердиктов).

### 12.3. Компоненты
- **Шапка карточки:** надзаголовок (бейдж `maroon` с римским номером или категорией + текст `blue` капслоком) → заголовок `hepTitle` `navy` → **двойная линейка** (2 pt `ink` + 0.5 pt `ink`, зазор 2 pt). Строка источников, бейдж статуса и возрастные плашки скрыты флагами (F-2026-12-12-5); источники и «Checked MM/YYYY» — одной строкой `hepCitation` под тонкой линией в самом низу карточки (`CardSourcesFooter`). Фиксированная шапка растёт с Dynamic Type только до AX1 (D-2026-12-13-4).
- **Блок-секция:** скругление `Radius.medium`, заливка tint-цветом смысла блока (нейтральный блок — `surface`, справочная заметка — `infoTint`), **верхняя полоса 4 pt** насыщенного цвета (red flags — crit, first contact — info/navy, don't miss — urg, нейтральное — navy), мягкая тень, без обводки. Вложенные в уже размеченный раздел нейтральные панели полосы не получают. Заголовок `hepSectionHeading` `ink`, пункты — квадратные маркеры `▪`.
- **Нумерация разделов** анатомии карточки римскими цифрами, как разделы уроков, подряд по показанным разделам: I Algorithm · II First contact · III Don't miss · IV Why · V Pearls (Guidelines и Test yourself пока скрыты флагами, D-2026-12-05-1). Один показанный раздел (карточка только с ключом) не нумеруется и не получает заголовка (F-2027-01-01-1).
- **Таблицы:** шапка `navy` с жирным текстом `onSolid`, строки — зебра `surface`/`background`, первая колонка жирная. Ячейка вердикта — сплошная заливка цветом вердикта, `hepTag` цветом `onSolid` (на `urg`/`gap` — `onBright`) по центру.
- **Стат-карточка** (пороги, ключевые числа): `surface`, верхняя полоса цветом смысла, большое число `hepMetric` `navy`, подпись `muted`.
- **Итоговая строка** блока — `hepTakeaway`; **источники** — `hepCitation` под тонкой линией.
- **Pathway:** ветки (`arm`) — tint + верхняя/левая метка цветом срочности по §12.2; исходы-pill — сплошные плашки семантических цветов с `hepTag` цветом `onSolid`/`onBright` (D-2026-10-18-4).
- **Чипы и сегменты** (возраст, калькуляторы): выбранный — заливка `navy`, белый текст; невыбранный — `surface`, `ink`.
- **Главный экран:** плитки-категории — белые карточки с верхней полосой `navy`, иконка `navy`, название `hepSectionHeading`; плитка Reference — `surface`.
- **Иконка приложения и launch screen:** фон `navy`, «HEP» белым Avenir Next Heavy.
- **Анимации (GIF) для карточек:** `design/animations/<id>/`, холст 360 × 480 pt (экспорт @2x), две версии — светлая и тёмная, только токены §12.1–12.2; подписи — блок `surface` с полосой `navy` и `hepTakeaway`. Формат и экспорт — `design/animations/README.md`.

### 12.4. Правила
- Никаких цветов и шрифтов «по месту»: только токены из Assets и `DesignSystem.swift`. Новый токен — сначала сюда.
- Контраст текста ≥ 4.5:1 в обеих темах; проверять снимками светлой и тёмной темы.
- Сравнивать результат с `design/reference/`: если экран не похож на слайд урока по духу — он не готов.

