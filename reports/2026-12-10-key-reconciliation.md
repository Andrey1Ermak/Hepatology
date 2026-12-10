# Сверка «было → стало»: раскатка ключа-определителя (F-2026-12-06-1), проход 4

2026-12-10. Карточка `chol_preterm_pn`. Старый путь `Content/Pathways/chol_preterm_pn.json` **не удалён**: флаг `FeatureFlags.showsDecisionKeys = false` возвращает его. Плашка Red flags пока на экране (D-2026-12-07-2); все её строки уже есть в ключе (таблица ниже).

## Как проверялось
1. Каждая строка старого пути сравнена с текстом ключа: исходы и заметки перенесены дословно. Ниже — только то, что изменилось.
2. `testDecisionKeyKeepsEveryPathwayLink`: ключ и путь ведут на одни и те же карточки (inr_prolonged, chol_0_3m, ref_imaging) и калькуляторы (c_conj_bili, c_vitamins).
3. `testEveryDecisionKeyIsSoundAndOwned`: нет тупиков, циклов и недостижимых шагов.
4. Клиническое ревью (см. отчёт дня).

## chol_preterm_pn

Порядок шагов: Is the infant sick? → Stool first → Does the course fit PN cholestasis? → Treat PN cholestasis, then follow.

| Было (путь) | Стало (ключ) | Смысл и срочность |
|---|---|---|
| Номера шагов, «Go to step N» | Переходы задают ответы | Только навигация |
| Шаг 1: сепсис → floor | sick, первый ответ: дословно, затем → стул | Без изменений |
| Шаг 1: «INR prolonged or any bleeding» → step «Vitamin K IV now (confirm the dose with pharmacy)…», ссылка inr_prolonged | Тот же исход: «**Parenteral** vitamin K now — IV; confirm the dose with pharmacy…», затем → стул | Слово «parenteral» — из строки Red flags; путь введения прежний (IV) |
| — (в пути только в шаге 5) | sick, **новый** ответ «Long PN or short bowel with falling platelets, a growing spleen, ascites or GI bleeding» → picu IFALD | Строка Red flags 5: портальная гипертензия при IFALD распознаётся сразу, а не только на этапе наблюдения |
| Шаг 1: «Stable — go to step 2» | Ответ «Stable» → стул | — |
| — | Заметка шага sick (жёлтая): «A sudden rise in direct bilirubin in a stable infant on PN is a sign of infection until proved otherwise» | Перенесена мысль pearl и строки Red flags 2; новых фактов нет |
| Шаг 2: строка о стуле | stool, заметка дословно | — |
| Шаг 2: калькулятор c_conj_bili на исходе «≥ 1.0» | Заметка шага stool «Cholestasis: direct or conjugated ≥ 1.0 mg/dL» со ссылкой на c_conj_bili | Порог прежний |
| Шаг 2: 3 исхода | stool: 3 ответа дословно, светлый стул первым; «Take the top one that fits» | — |
| Шаг 3: 3 строки | fit: заметки дословно | — |
| Шаг 3: «Not PN cholestasis — full infant cholestasis workup, atresia first» | «Not PN cholestasis — **obstruction until proved otherwise**: full infant cholestasis workup, atresia first»; ответ поставлен **первым** | Формулировка строки Red flags 4 |
| — (в пути только в шаге 5: «…or an abnormal scan») | fit, **новый** ответ «Abnormal scan» → тот же исход шага 5 (hepatology today; biopsy and cholangiogram; HIDA…) | Путь требовал «ultrasound unremarkable» для метки PN cholestasis, но не говорил, что делать при изменённом УЗИ на этом шаге; исход взят из шага 5 |
| Шаг 3: «Course fits…» → метка PNAC (Christensen 2007) | fit, третий ответ: тот же текст («— treat it and keep watching» вместо «treat (step 4) and keep watching (step 5)») → treat | Только навигация |
| Шаг 4: 8 строк лечения | treat: 8 заметок дословно; Levit 2016 — жёлтая | — |
| Шаг 5: строка «Direct bilirubin every 1–2 weeks while on PN; stool color daily (expert opinion)» | treat, последняя заметка (голубая) | — |
| Шаг 5: 3 исхода (dc → step → picu) | treat: те же 3 исхода в обратном порядке (picu → step → dc); «act on every line that fits» | Самый срочный первым |

### Red flags → ключ (chol_preterm_pn)
| Строка Red flags | Где в ключе |
|---|---|
| Pale stools → atresia; ultrasound now, hepatology and surgery today; never accept PN as the cause | stool, первый ответ (step), ссылка chol_0_3m |
| Sudden rise in direct bilirubin in a stable infant, or lethargy, apnea, feed intolerance, temperature instability → sepsis; cultures, antibiotics now | sick, первый ответ (floor) + заметка шага |
| INR prolonged or any bleeding → parenteral vitamin K now; not correcting → transplant center | sick, второй ответ (step), ссылка inr_prolonged |
| Direct bilirubin rising on full feeds or after PN stops → obstruction, not PN cholestasis | fit, первый ответ; treat, второй ответ |
| Long PN with falling platelets, growing spleen or GI bleeding → intestinal-failure center now | sick, третий ответ (picu); treat, первый ответ (picu) |

## Долг в тех же файлах
- `unconj_bili` (ключ и путь младенца): «Breast-milk jaundice can last for weeks» → «can last up to 3 months (AAP 2022)»; триггер «still jaundiced at 3 months (expert opinion)» → «still jaundiced at 3 months (expert opinion; breast-milk jaundice lasts up to 3 months, AAP 2022)». Порог (3 месяца) и исход не изменились; источник — конспект полного текста `library/notes/aap_2022_hyperbili.md` (p. 3).
