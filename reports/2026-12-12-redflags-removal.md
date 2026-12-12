# Red flags → ключ: финальная сверка перед скрытием плашки (2026-12-12)

Feedback F-2026-12-04-5, шаг 4; F-2026-12-06-1. Решение — D-2026-12-12-1.

**Метод.** Независимый клинический рецензент (субагент) заново прошёл каждую строку плашки Red flags в 10 карточках. Покрытием считались только блоки, которые видны при включённом ключе: сам ключ, First contact, Don't miss и другие видимые заметки. Age и Pathway сейчас скрыты, поэтому они не в счёт. Найденные пробелы исправлены в ключах **до** скрытия, затем рецензент проверил исправления во втором круге.

**Что изменилось на экране.** Плашка Red flags скрыта на всех 10 карточках с ключом. Её JSON сохранён: при `FeatureFlags.showsDecisionKeys = false` она возвращается вместе со старыми путями.

## Итог по карточкам

| Карточка | Строк | До исправлений | Исправлено сегодня | Итог |
|---|---|---|---|---|
| alp_isolated | 5 | все OK (первый шаг ключа «Is the child sick?») | — | OK |
| alt_elevated | 5 | **PARTIAL/MISSING в ветке 0–28 дней; понижение срочности в ветках 0–28 дней и 1–12 мес** | см. ниже | OK (круг 2) |
| ast_isolated | 4 | **понижение срочности: острый Вильсон** | см. ниже | OK (круг 2) |
| chol_0_3m | 7 | все OK | — | OK |
| chol_preterm_pn | 5 | все OK | — | OK |
| ggt_isolated | 6 | все OK (включая ВЗК и тёмную мочу в шаге sick) | — | OK |
| inr_prolonged | 8 | все OK | — | OK |
| kasai_fever | 5 | все OK (crit-заметка «assess now» на первом шаге; люмбальная пункция — в Don't miss) | — | OK |
| neo_jaundice | 7 | все OK, «now» в обеих возрастных ветках | — | OK |
| unconj_bili | 6 | все OK | пометка «(expert opinion)» возвращена в ответ «above the lab's upper limit» | OK |

## alt_elevated — было → стало

| Строка Red flags | Было в ключе | Стало |
|---|---|---|
| Call PICU / transplant center now (encephalopathy, hypoglycemia, renal failure, shock, PALF INR) | первый шаг всех 4 возрастов | без изменений |
| Newborn, ill, with hepatitis → IV acyclovir now | `neo_sick` | без изменений |
| Possible acetaminophen ingestion → NAC now; ALT > 15 × ULN → send a level | 1–12 мес, 1–10 лет, 11–18 лет; **нет в 0–28 дней** | `neo_sick`: crit-заметка «ALT > 15 × ULN with no clear cause: send an acetaminophen level now» и ответ «Possible acetaminophen exposure with a raised ALT — including dosing errors» → «Start IV NAC now; send acetaminophen level — do not wait for it» (калькулятор nac) |
| INR > 1.5 → IV vitamin K, recheck, hepatology today | все ветки | без изменений |
| Same-day hepatology: jaundice, pale stools or dark urine | 0–28 дней и 1–12 мес: «Fractionated bilirubin today» **без hepatology** | «Fractionated bilirubin and same-day hepatology: direct or conjugated ≥ 1.0 mg/dL = cholestasis» |
| Same-day hepatology: bleeding; ALT > 10 × ULN; liver mass; large liver or spleen, or low platelets | все, **кроме 0–28 дней** | `neo_sick`: ответ «Bleeding · ALT > 10 × ULN · liver mass · large liver or spleen, or low platelets» → «Same-day hepatology» |

Эти пробелы аудит 2026-12-05 уже отмечал (строки 4, 5, 7–11). Ключ alt_elevated собирался как макет 2026-12-06, до правила «перенос Red flags в том же проходе», и после этого не перепроверялся.

## ast_isolated — было → стало

| Строка Red flags | Было в ключе | Стало |
|---|---|---|
| Rhabdomyolysis → ED now | шаг sick | без изменений |
| Myocarditis → ED now; murmur in a well child → cardiology today | шаг sick | без изменений |
| Pallor, jaundice or dark urine with anemia → hemolysis workup today | шаг sick | исход получил crit-заметку: «Coombs-negative and the child is sick: think acute Wilson disease — INR now, call hepatology / transplant center now.» |
| Coombs-negative hemolysis with jaundice in a sick child → acute Wilson, INR now, call now | ответ требовал «low ALP»: без известной низкой ЩФ ребёнок попадал в «today» | ответ «Coombs-negative hemolysis with jaundice in a sick child (a low ALP is a further clue)» |
| ALT also raised, jaundice without hemolysis, low platelets or large spleen → not isolated | шаг isolated, без «jaundice without hemolysis» | ответ «Low platelets, large spleen, jaundice without hemolysis, or abnormal GGT, direct bilirubin or INR» |

Не блокирует, оставлено как есть: в chol_0_3m и neo_jaundice ахоличный стул стоит на 3-м шаге, после двух проходных; в kasai_fever триггер «recurrent / bile lakes» находится только в шаге after.
