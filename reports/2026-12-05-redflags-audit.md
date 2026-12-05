# Сверка Red flags с остальной карточкой — 2026-12-05

Задача: шаг 1 решения F-2026-12-04-5 (убрать блок Red flags только после того, как каждая его строка найдёт место в другом разделе карточки). Сегодня в приложении ничего не меняется.

**Метод.** Текст Red flags каждой из 10 карточек разбит на атомарные утверждения (признак → действие → срочность). Каждое утверждение искалось в **видимых** разделах: все ветки алгоритма (`Pathways/*.json`, включая все ветки `age_switch`), First contact, Don't miss, Why, Pearls. Guidelines и Test yourself скрыты в UI и не засчитывались. Статусы:
- **C (COVERED)** — тот же признак, то же действие и та же срочность;
- **P (PARTIAL)** — есть, но что-то теряется: срочность, порог, действие, ветка возраста, метка доказательности;
- **U (UNIQUE)** — больше нигде не видно.

Пометка «глубина» означает, что совпадение есть, но стоит не на первом шаге алгоритма, а за развилкой. Без красной плашки до него можно не дойти, если читать сверху вниз. Это не потеря текста, но это потеря принципа «красные флаги первыми» (§3.2).

## Сводка

| Карточка | Утверждений | C | P | U | Убрать без потерь сейчас? |
|---|---|---|---|---|---|
| `alp_isolated` | 7 | 6 | 1 | 0 | Почти: дописать pale stools / dark urine; флаги лежат на шагах 2, 3 и 5 — нужен шаг 0 |
| `alt_elevated` | 11 | 4 | 7 | 0 | **Нет**: в ветке 0–28 d нет ацетаминофена и всей строки «Same-day hepatology»; в ветках 0–28 d и 1–12 mo желтуха ведёт только к анализу, а не к гепатологу в тот же день |
| `ast_isolated` | 8 | 6 | 2 | 0 | Почти: в алгоритме Wilson требует низкую ЩФ (в Red flags — нет); «jaundice without hemolysis» как клинический признак |
| `chol_0_3m` | 11 | 10 | 1 | 0 | Почти: «rising direct bilirubin → hepatology and surgery the same day» |
| `chol_preterm_pn` | 7 | 7 | 0 | 0 | **Да** |
| `ggt_isolated` | 7 | 5 | 1 | 1 | Нет: ВЗК-симптомы → calprotectin, GI this week — уникально |
| `inr_prolonged` | 9 | 8 | 1 | 0 | Почти, но есть структурная проблема: все флаги «sick child» — в шаге 2, **после** шага 1 «Is the INR real? redraw» |
| `kasai_fever` | 8 | 7 | 1 | 0 | Почти: «assess now» превращается в «Same day» для одиночного признака |
| `neo_jaundice` | 9 | 6 | 3 | 0 | Нет: пролонгированный INR без кровотечения, «neonatal team now» (первые 24 ч и порог фототерапии) теряют «now» |
| `unconj_bili` | 9 | 7 | 2 | 0 | Почти: известный Криглер–Найяр есть только в ветке 1–18 y; метка «expert opinion» потеряна |
| **Итого** | **86** | **66** | **19** | **1** | Готова 1 карточка из 10; 7 закрываются точечными правками; `alt_elevated` и `neo_jaundice` требуют больше работы |

Общие замечания:
1. Большинство PARTIAL — не пропавшая информация, а **потерянная срочность** («now» → «today» / нет слова) или **отсутствие строки в одной из возрастных веток**. Правки дешёвые, но их много.
2. В пяти карточках флаги лежат не на первом шаге (`alp_isolated` — шаги 2/3/5, `ast_isolated` — шаг 2, `inr_prolonged` — шаг 2 после повторного забора, `unconj_bili` 1–12 mo — шаг 2, `neo_jaundice` — порог фототерапии в шаге 4). Если Red flags убрать, у каждого алгоритма должен быть первый шаг «Is the child sick?», где собраны все флаги «now».
3. F-2026-12-04-7 (переделка Algorithm в дерево-определитель) перепишет эти же пути. Переносить флаги лучше **одновременно** с перестройкой дерева, а эту таблицу использовать как чек-лист приёмки: после перестройки каждая строка должна получить C.

---

## alp_isolated

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Jaundice, pale stools or dark urine: not isolated — fractionated bilirubin and hepatology today" | P | `alp_isolated` шаг 2: "Direct bilirubin raised, or jaundice → Hepatology today: cholestasis workup"; fractionated — First contact "Total and direct bilirubin". **Теряются pale stools и dark urine**; глубина: шаг 2 (только при высокой ЩФ) | Новый шаг 0 «Is the child sick?»: out "Jaundice, pale stools or dark urine → Not isolated — fractionated bilirubin and hepatology today" |
| 2 | "Fever with bone pain, or refuses to bear weight: emergency department now — infection or leukemia" | C (глубина) | Шаг 3: "Fever with bone pain, or refuses to bear weight → Emergency department now: infection or leukemia" | Поднять в шаг 0 |
| 3 | "Night bone pain, limp, bone swelling or a mass, weight loss: today — X-ray, CBC with smear" | C (глубина) | Шаг 3: "Night bone pain, limp, swelling, a mass or weight loss → Today: X-ray, CBC with smear, LDH, uric acid" | Поднять в шаг 0 |
| 4 | "oncology if a lesion or abnormal smear" | C | Шаг 3: "oncology if a lesion or abnormal smear (expert opinion)" | — |
| 5 | "A normal X-ray does not exclude leukemia." | C | Don't miss: "Leukemia — bone pain or limp with a normal X-ray: CBC with smear" | — |
| 6 | "Seizure, tetany or stridor in a child with possible rickets: emergency department now — calcium" | C (глубина) | Шаг 3: "Seizure, tetany or stridor → Emergency department now: calcium" | Поднять в шаг 0 |
| 7 | "Sick, jaundiced child with a LOW ALP and Coombs-negative hemolysis: think acute Wilson disease — INR now, call hepatology / transplant center now" | C (глубина) | Шаг 5: "Sick, jaundiced, Coombs-negative hemolysis → Think acute Wilson disease: INR now; call hepatology / transplant center now" | Поднять в шаг 0 (с условием "LOW ALP") |

## alt_elevated

Ветки: 0–28 d (`alt_elevated_neo`), 1–12 mo (`_infant`), 1–10 y (`_child`), 11–18 y (`_teen`). Ветки infant/child/teen в шаге 1 почти совпадают с Red flags; ветка neo короче.

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Call PICU / transplant center now: encephalopathy, hypoglycemia, renal failure, shock" | C | Шаг 1 во всех 4 ветках: "Encephalopathy, hypoglycemia, renal failure or shock … → Call PICU / transplant center now" (в neo — "Call NICU / transplant center now") | — |
| 2 | "or INR not corrected by IV vitamin K: ≥ 1.5 with encephalopathy or ≥ 2.0 without" | C | Там же: "INR ≥ 1.5 with encephalopathy, ≥ 2.0 without, not corrected by IV vitamin K" | — |
| 3 | "Newborn, ill, with hepatitis: think herpes simplex virus (HSV) — start IV acyclovir now" | C | neo шаг 1: "Ill newborn with hepatitis — think herpes simplex virus (HSV) → Start empiric IV acyclovir now" | — |
| 4 | "Possible acetaminophen ingestion with a raised ALT: start IV N-acetylcysteine (NAC) now and send a level" | P | infant/child/teen шаг 1: "Start IV N-acetylcysteine (NAC) now; send acetaminophen level". **В ветке 0–28 d отсутствует**; в Don't miss: "Acetaminophen … level now" — без NAC | neo шаг 1: out "Possible acetaminophen ingestion with a raised ALT → Start IV N-acetylcysteine (NAC) now and send a level" + link_calc_id `nac` |
| 5 | "ALT > 15 × upper limit of normal (ULN) with no clear cause: send a level" | P | infant/child/teen шаг 1: "ALT > 15 × ULN with no clear cause: send an acetaminophen level now." **Нет в 0–28 d** | neo шаг 1: row "ALT > 15 × ULN with no clear cause: send an acetaminophen level now." |
| 6 | "INR > 1.5: give IV vitamin K, recheck INR, call hepatology today" | C | Все ветки: "INR > 1.5 → IV vitamin K, recheck INR; same-day hepatology / NICU" (neo); "Give IV vitamin K and recheck INR; same-day hepatology" (остальные) | — |
| 7 | "Same-day hepatology: jaundice, pale stools or dark urine" | P | child/teen: "Jaundice, pale stools or dark urine · … → Same-day hepatology" — C. **neo**: "Jaundice, pale stools or dark urine → Fractionated bilirubin today" — нет гепатолога в тот же день. **infant**: "Jaundice beyond 2 weeks of age, or pale stools or dark urine at any age → Fractionated bilirubin today" — нет гепатолога, и желтуха засчитывается только после 2 недель | neo и infant шаг 1: "Jaundice, pale stools or dark urine → Fractionated bilirubin today and same-day hepatology: direct or conjugated ≥ 1.0 mg/dL = cholestasis" (оставить c_conj_bili) |
| 8 | "Same-day hepatology: bleeding" | P | infant/child/teen: "Bleeding · ALT > 10 × ULN · … → Same-day hepatology". **Нет в 0–28 d** | neo шаг 1: out "Bleeding · ALT > 10 × ULN · liver mass · large liver or spleen, or low platelets → Same-day hepatology / NICU" (закрывает № 8–11) |
| 9 | "Same-day hepatology: ALT > 10 × ULN" | P | infant/child/teen шаг 1 и шаг 4 ("ALT > 10 × ULN → Same-day panel and hepatology"). **Нет в 0–28 d** | см. № 8 |
| 10 | "Same-day hepatology: liver mass" | P | infant/child/teen шаг 1. **Нет в 0–28 d** | см. № 8 |
| 11 | "Same-day hepatology: large liver or spleen, or low platelets" | P | infant/child/teen шаг 1. **Нет в 0–28 d** | см. № 8 |

## ast_isolated

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Dark or cola urine, muscle pain, swelling or weakness: think rhabdomyolysis — emergency department now (CK, creatinine, potassium, urinalysis)" | C | Шаг 2: "Dark or cola urine, muscle pain, swelling or weakness → Emergency department now: CK, creatinine, potassium, urinalysis"; диагноз — Don't miss "Rhabdomyolysis" | По желанию дописать "think rhabdomyolysis" в out |
| 2 | "Heart failure, fainting, or chest pain with breathlessness: think myocarditis — emergency department now (ECG, troponin)" | C | Шаг 2: "… → Emergency department now: ECG, troponin"; Don't miss "Cardiac injury — myocarditis" | По желанию "think myocarditis" в out |
| 3 | "New murmur or chest pain in a well child: ECG, troponin, cardiology today" | C | Шаг 2: "New murmur or chest pain, otherwise well → ECG, troponin, cardiology today" | — |
| 4 | "Pallor, jaundice or dark urine with anemia: hemolysis workup today" | C | Шаг 2: "Pallor, jaundice or dark urine with anemia → Hemolysis workup today: CBC, reticulocytes, LDH, haptoglobin, bilirubin, DAT" | — |
| 5 | "Coombs-negative hemolysis with jaundice in a sick child: think acute Wilson disease — INR now, call hepatology / transplant center now" | P | Шаг 2: "Coombs-negative hemolysis, jaundice, low ALP — sick child → … INR now; call hepatology / transplant center now". **В алгоритме добавлено обязательное условие "low ALP"**, поэтому триггер уже, чем в Red flags | Шаг 2: признак "Coombs-negative hemolysis with jaundice in a sick child (low ALP is a clue)" — как в `unconj_bili` |
| 6 | "ALT also raised: not isolated — use the Elevated Transaminases card" | C | Шаг 1: "ALT also raised → Not isolated — follow Elevated Transaminases" | — |
| 7 | "jaundice without hemolysis: not isolated — use the Elevated Transaminases card" | P | Шаг 1: "Low platelets, large spleen, or abnormal GGT, direct bilirubin or INR → Not isolated". Покрыт лабораторный признак (direct bilirubin), **клинический признак «jaundice without hemolysis» не назван** | Шаг 1: "Jaundice without hemolysis, low platelets, large spleen, or abnormal GGT, direct bilirubin or INR → Not isolated — possible liver disease: follow Elevated Transaminases" |
| 8 | "low platelets or a large spleen: not isolated" | C | Шаг 1, см. № 7 | — |

## chol_0_3m

Ветки 0–28 days и 1–3 months в части флагов совпадают дословно.

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Looks sick — poor feeding, vomiting, lethargy, temperature instability: emergency department or admit now; blood and urine culture, glucose, INR" | C | Шаг 1 обеих веток: "Poor feeding, vomiting, lethargy, fever or low temperature, poor color → Emergency department or admit now: blood culture, catheter urine culture … glucose; INR" | — |
| 2 | "IV acyclovir if ALT is raised or INR prolonged — sepsis, galactosemia, HSV, adrenal crisis" | C | Там же: "IV acyclovir now if ALT is raised or INR prolonged … Sepsis, galactosemia, HSV and adrenal crisis until proved otherwise" | — |
| 3 | "Pale, clay-colored or white stools: pediatric hepatology and surgery the same day — biliary atresia until proved otherwise" | C | Шаг 4 (neo) / 3 (infant): "Pale, clay-colored or white stools → Call pediatric hepatology and surgery today: biliary atresia until proved otherwise" | — |
| 4 | "or a rising direct bilirubin: pediatric hepatology and surgery the same day" | P | Только "Pigmented stools, direct ≥ 1.0 → finish the parallel workup within one or two days" и при наблюдении "direct keeps rising → back to the cholangiogram". **Срочность «same day» и вызов хирурга при нарастающем прямом билирубине теряются** | Шаг «Stool first» обеих веток: out "Pigmented stools but direct bilirubin rising → Call pediatric hepatology and surgery today: biliary atresia until proved otherwise" |
| 5 | "INR prolonged or any bleeding: parenteral vitamin K now; recheck INR the next day" | C | Шаг 1: "INR prolonged, no bleeding → Vitamin K IV or subcutaneously now … recheck INR the next day"; "Active bleeding → … vitamin K IV now" | — |
| 6 | "Not correcting → liver failure: call a transplant center" | C | Шаг 1: "Does not correct → liver failure: call a transplant center" | — |
| 7 | "Liver failure in the first weeks: IV acyclovir now, before the HSV PCR; think GALD — call a transplant center" | C | Шаг 1: "Liver failure in the first weeks … → IV acyclovir now, before the HSV PCR … Think gestational alloimmune liver disease (GALD) … call a transplant center" | — |
| 8 | "Galactosemia possible: stop breast milk and lactose formula now, on suspicion — do not wait for results. Urine reducing substances before the switch if it costs no time; red-cell GALT before any transfusion" | C | Шаг 1, дословно | — |
| 9 | "Hypoglycemia, micropenis or midline defects: hypopituitarism — never delay glucose; critical sample if it takes seconds" | C | Шаг 1: "Hypopituitarism: draw the critical sample … if it takes seconds, then treat the glucose — never delay glucose" | — |
| 10 | "hydrocortisone before levothyroxine, no fasting" | C | Шаг 1: "hydrocortisone before levothyroxine. Do not fast this infant for the ultrasound" | — |
| 11 | "Contractures or renal tubular signs: suspect ARC — no percutaneous liver biopsy" | C | Шаг 1: "Contractures, renal tubular signs (ARC syndrome possible) → No percutaneous liver biopsy" | — |

## chol_preterm_pn

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Pale, clay-colored or white stools: biliary atresia until proved otherwise — ultrasound now and call pediatric hepatology and surgery today" | C | Шаг 2: "→ Biliary atresia until proved otherwise: ultrasound now, call pediatric hepatology and surgery today" | — |
| 2 | "Never accept PN as the cause of pale stools." | C | Шаг 2: "Never accept PN as the cause of pale stools" | — |
| 3 | "Sudden rise in direct bilirubin in a stable infant, or new lethargy, apnea, feed intolerance or temperature instability: sepsis until proved otherwise — blood culture (line and peripheral), urine culture, antibiotics now" | C | Шаг 1: "→ Sepsis until proved otherwise: blood culture (line and peripheral), catheter urine culture, antibiotics now" | — |
| 4 | "INR prolonged or any bleeding: parenteral vitamin K now; recheck INR" | C | Шаг 1: "Vitamin K IV now (confirm the dose with pharmacy); recheck INR" | — |
| 5 | "Not correcting → liver failure: call a transplant center" | C | Шаг 1, дословно | — |
| 6 | "Direct bilirubin still rising on full feeds or after PN stops: obstruction until proved otherwise — not PN cholestasis" | C | Шаг 5: "Rising despite advancing feeds, still raised after PN stops … → Obstruction until proved otherwise: hepatology today"; шаг 3: "Not PN cholestasis" | — |
| 7 | "Long PN with falling platelets, a growing spleen or GI bleeding: IFALD with portal hypertension — refer to an intestinal-failure center now" | C | Шаг 5: "→ IFALD with portal hypertension: refer to an intestinal-failure center now" | — |

## ggt_isolated

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Jaundice, pale stools … or itch: not isolated — fractionated bilirubin and hepatology today" | C | Шаг 1: "Direct bilirubin raised, jaundice, pale stools or itch → Hepatology today: cholestasis workup"; First contact "Total and direct bilirubin" | — |
| 2 | "… dark urine …" (в той же строке) | P | **Dark urine в алгоритме не упомянута** | Шаг 1: "Direct bilirubin raised, jaundice, pale stools, dark urine or itch → Hepatology today: fractionated bilirubin, cholestasis workup" |
| 3 | "Vomiting blood, black stools or active bleeding: emergency department now" | C | Шаг 1, дословно | — |
| 4 | "Fever with jaundice or right upper quadrant pain: think cholangitis or a stone — emergency department now (blood cultures, ultrasound)" | C | Шаг 1: "→ Emergency department now: blood cultures, ultrasound — cholangitis or a stone" | — |
| 5 | "Fever or rash after a new antiepileptic drug: think DRESS or drug-induced liver injury — same day" | C | Шаг 2: "Fever, rash or lymph nodes in the first months of a new drug → Same day: think DRESS or drug-induced liver injury" (шире, включает АЭП) | — |
| 6 | "Bloody diarrhea, weight loss or poor growth: think IBD — fecal calprotectin, pediatric GI this week" | **U** | Calprotectin есть только в шаге 3 ("Still raised … fecal calprotectin" после повтора в пределах 3 месяцев) и "Raised calprotectin → Pediatric GI". **Симптомы-триггеры и срок «this week» нигде не видны**; Don't miss — "IBD may be silent" (обратный смысл) | Шаг 1: out "Bloody diarrhea, weight loss or poor growth → Think IBD: fecal calprotectin, pediatric GI this week" |
| 7 | "Large spleen or low platelets: not isolated — possible advanced liver disease; hepatology within days" | C | Шаг 1: "Large spleen or low platelets, no bleeding → Hepatology within days: possible portal hypertension or advanced liver disease" | — |

## inr_prolonged

Структурная проблема: шаг 1 — "Is the INR real?" (redraw by clean venipuncture), а все флаги «sick child» — в шаге 2. Без красной плашки кровоточащий ребёнок формально проходит через повторный забор. До удаления Red flags шаг 2 нужно поставить первым или добавить в шаг 1 строку "Bleeding or sick: go to step 2 now — do not wait for a redraw".

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Active or intracranial bleeding — in an infant also vomiting, bulging fontanelle, seizures or lethargy: think vitamin K deficiency bleeding — emergency department / PICU now" | C (глубина) | Шаг 2: "→ Emergency department / PICU now"; VKDB — Don't miss "Late vitamin K deficiency bleeding" | Поменять шаги 1 и 2 местами (см. выше) |
| 2 | "IV vitamin K at once; in an infant, urgent head imaging; PCC or plasma for life-threatening bleeding" | C | Шаг 2: "IV vitamin K; urgent head imaging in an infant; PCC or plasma for life-threatening bleeding" | — |
| 3 | "Ill newborn with a prolonged INR: think HSV and sepsis — start IV acyclovir and antibiotics now, PICU, call hepatology" | C | Шаг 2, дословно | — |
| 4 | "Encephalopathy, hypoglycemia, or jaundice with ALT in the thousands: treat as acute liver failure — give parenteral vitamin K and call hepatology / transplant center now. Do not wait for the recheck." | C | Шаг 2: "→ Treat as acute liver failure: give parenteral vitamin K and call hepatology / transplant center now — do not wait for the recheck" | — |
| 5 | "INR not corrected by vitamin K — ≥ 1.5 with encephalopathy or ≥ 2.0 without: PALF coagulopathy criterion — call hepatology / transplant center now" | C | Шаг 4: "INR ≥ 2.0, or ≥ 1.5 with encephalopathy → Meets the PALF coagulopathy criterion: call hepatology / transplant center now" | — |
| 6 | "Sepsis or shock with low platelets or falling fibrinogen: think DIC — PICU" | C | Шаг 2: "→ Think DIC: PICU; treat the cause" | — |
| 7 | "Young infant, INR out of proportion to the bilirubin: think tyrosinemia, galactosemia, GALD — admit, hepatology today" | C | Шаг 2: "→ Admit: think tyrosinemia …, galactosemia …, GALD; parenteral vitamin K; hepatology today" | — |
| 8 | "Prolonged INR with jaundice or pale stools in an infant: cholestasis until proven otherwise — parenteral vitamin K and fractionated bilirubin today; call hepatology" | P | Шаг 3: "INR > 1.5, or any infant: call hepatology today while you give vitamin K"; шаг 4 (только **после** повторного INR на следующий день и только если INR нормализовался): "Infant → Fractionated bilirubin and stool color today". **Теряется связка «желтуха/ахолия + INR = холестаз» до пробы с витамином K и срок «today» для фракционирования** | Шаг 2 (или новый шаг 0): out "Infant with jaundice or pale stools → Cholestasis until proven otherwise: parenteral vitamin K and fractionated bilirubin today; call hepatology" + link_card_id `chol_0_3m` |
| 9 | "INR > 1.5 in a well child: give parenteral vitamin K and call hepatology today" | C | Шаг 3: "Give vitamin K IV or subcutaneously …"; "INR > 1.5, or any infant: call hepatology today while you give vitamin K" | — |

## kasai_fever

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "After a Kasai, any of: fever, paler stools, new or deeper jaundice, or a rising bilirubin or GGT: think cholangitis — assess now" | P | Шаг 2 (BARD): при 1A + 1B — "Suspected cholangitis — admit"; при одиночном признаке — "Only A, or only B … → **Same day**: blood culture, labs and ultrasound". **«Any of → assess now» превращается в «same day»** для одиночного признака | Шаг 1, out "Not septic": "Any of fever, paler stools, new or deeper jaundice, rising bilirubin or GGT → Think cholangitis: assess now — go to step 2; do not wait for a fever to start"; в шаге 2 "Same day" → "Now" для «Only A, or only B» (или явно оставить «same day» и записать решение в DECISIONS) |
| 2 | "blood culture, low threshold for IV antibiotics and admission" | C | Шаг 2: "BARD sets a very low threshold — if in doubt, treat as suspected cholangitis"; шаг 3: "Blood culture before the first dose" | — |
| 3 | "Fever is not required." | C | Шаг 1: "do not wait for a fever to start"; Don't miss "Cholangitis without fever"; Pearl "No fever, so not cholangitis." | — |
| 4 | "Shock, lethargy, poor perfusion or apnea: sepsis — resuscitate, culture, broad IV antibiotics now; check INR and glucose" | C | Шаг 1: "Resuscitate; blood culture, then broad IV antibiotics (meropenem-class) now; INR and glucose" | — |
| 5 | "Ill young infant: consider a lumbar puncture." | C | Шаг 1: "Ill-appearing young infant: consider a lumbar puncture" | — |
| 6 | "Bleeding: INR and vitamin K; GI bleeding may be variceal." | C | Шаг 1: "Check INR and give vitamin K; GI bleeding may be variceal" | — |
| 7 | "On oral prophylaxis: prophylaxis does not exclude cholangitis — treat it, with a different class." | C | Шаг 4: "On prophylaxis: choose a different class"; Pearl "She is on prophylaxis. Breakthrough is common — treat it, and use a different class." | — |
| 8 | "Recurrent episodes, multiple bile lakes, or bilirubin that does not come back down: call the transplant center." | C | Шаг 5: "→ Refer to a transplant center now" | — |

## neo_jaundice

Ветки: Under 2 weeks (`neo_jaundice_early`), 2 weeks and older (`neo_jaundice_prolonged`).

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Pale, clay-colored or white stools, or dark urine, at any age: fractionated bilirubin and INR today; pediatric hepatology the same day — biliary atresia until proved otherwise" | C | Шаг 2 обеих веток: "→ Same-day pediatric hepatology: fractionated bilirubin and INR today — biliary atresia until proved otherwise" | — |
| 2 | "Direct or conjugated bilirubin ≥ 1.0 mg/dL (17 µmol/L), at any total: cholestasis — call pediatric GI or hepatology today" | C | Шаг 3 обеих веток, дословно | — |
| 3 | "Jaundiced and sick — poor feeding, lethargy, vomiting, fever or low temperature: emergency department now; blood and urine culture, glucose, INR" | C | Шаг 1 обеих веток: "→ Emergency department now: blood and urine culture, urine reducing substances, glucose, INR" | — |
| 4 | "Galactosemia possible (vomiting on milk, E. coli sepsis, screen pending): urine reducing substances first, then stop breast milk and lactose formula — feed a soy-based or elemental formula" | C | Шаг 1 обеих веток: "Send urine reducing substances now, before the switch; then stop breast milk and lactose formula — feed a soy-based or elemental formula" | — |
| 5 | "Bleeding: vitamin K IV now — vitamin K deficiency bleeding until proved otherwise" | C | Шаг 1: "Bleeding … → Emergency department now: vitamin K IV (slowly) now … vitamin K deficiency bleeding until proved otherwise" | — |
| 6 | "… or prolonged INR: vitamin K IV now" | P | Без кровотечения — только шаг 3 (внутри "direct ≥ 1.0") и First contact: "INR — if prolonged, parenteral vitamin K and recheck INR". **Теряются «now», путь IV и формулировка «VKDB until proved otherwise»**; при прямом < 1.0 действия нет | Шаг 1 обеих веток: out "Prolonged INR, no bleeding → Vitamin K IV now — vitamin K deficiency bleeding until proved otherwise; recheck INR" + link_card_id `inr_prolonged` |
| 7 | "High-pitched cry, arching or abnormal tone: possible bilirubin encephalopathy — emergency department now" | C | Шаг 1 обеих веток: "→ Emergency department now: possible bilirubin encephalopathy" | — |
| 8 | "Jaundice in the first 24 hours: neonatal team now" | P | Шаг 1 early: "Visible jaundice in the first 24 hours of life → Pathologic until proved otherwise: bilirubin now; hemolysis workup …; neonatal team uses the AAP 2022 thresholds". **Нет «now» для вызова neonatal team** | Там же: "… bilirubin now; neonatal team now (AAP 2022 thresholds); hemolysis workup …" |
| 9 | "or bilirubin near the AAP 2022 phototherapy threshold: neonatal team now" | P | Шаг 4 early: "Near or above the AAP 2022 phototherapy threshold, or rising fast → Neonatal team: phototherapy per AAP 2022". **Нет «now»; глубина — шаг 4** | Шаг 1 early: out "Bilirubin near the AAP 2022 phototherapy threshold → Neonatal team now: phototherapy per AAP 2022" (шаг 4 оставить) |

## unconj_bili

Ветки: 1–12 mo (`unconj_bili_infant`), 1–18 y (`unconj_bili_child`).

| № | Строка Red flags | Статус | Где уже есть / что теряется | Куда перенести |
|---|---|---|---|---|
| 1 | "Under 28 days: neonatal team — use the AAP 2022 phototherapy and escalation thresholds." | C | infant шаг 1, дословно (+ ссылка на `neo_jaundice`) | — |
| 2 | "Jaundice with poor feeding, lethargy, high-pitched cry, arching or abnormal tone: possible bilirubin encephalopathy — emergency department now" | C (глубина) | infant шаг 2: "Poor feeding, lethargy, high-pitched cry, arching or abnormal tone → Emergency department now → NICU/PICU: possible bilirubin encephalopathy". Шаг 1 отсылает к шагу 2 только при "Pallor, rapid heart rate or poor feeding" — **без high-pitched cry, arching, tone** | infant шаг 1: "Pallor, rapid heart rate, poor feeding, lethargy, high-pitched cry, arching or abnormal tone: go to step 2 first." |
| 3 | "also evaluate for sepsis" | C | infant шаг 2: "sepsis evaluation" | — |
| 4 | "Infant with total bilirubin at or near the AAP 2022 phototherapy threshold (any cause), bilirubin:albumin molar ratio ≥ 1.0, or bilirubin rising day by day without hemolysis (think Crigler–Najjar type I): admit for intensive phototherapy now, check bilirubin and albumin, call hepatology today" | C | infant шаг 2: "→ Admit: intensive phototherapy now; bilirubin and albumin; call hepatology today" | — |
| 5 | "Pallor, dark (tea-colored) urine, rapid heart rate: acute hemolysis — emergency department now" | C | infant шаг 2 и child шаг 1: "→ Emergency department now: acute hemolysis" | — |
| 6 | "Hemolysis with a negative direct antiglobulin (Coombs) test, jaundice and low ALP in a sick child: think acute Wilson disease — INR now, call hepatology / transplant center now" | C | child шаг 1: "→ Think acute Wilson disease (low ALP is a clue): INR now; call hepatology / transplant center now" (в ветке 1–12 mo нет — клинически ожидаемо) | — |
| 7 | "Known Crigler–Najjar with fever, vomiting or fasting: same-day bilirubin and albumin; call hepatology" | P | child шаг 1: "→ Same-day bilirubin and albumin; call hepatology today — risk of kernicterus". **В ветке 1–12 mo отсутствует** — младенец с известным CN I не получает этого действия | infant шаг 2: out "Known Crigler–Najjar with fever, vomiting or fasting → Same-day bilirubin and albumin; call hepatology today — risk of kernicterus" |
| 8 | "Pale stools at any age: same-day hepatology." | C | infant шаг 1: "→ Same-day pediatric hepatology"; child шаг 2: "→ Conjugated problem: same-day hepatology" | — |
| 9 | "Direct or conjugated bilirubin ≥ 1.0 mg/dL, or direct or conjugated above your laboratory's upper limit (expert opinion), in an infant: not unconjugated — call hepatology today; biliary atresia until proved otherwise" | P | infant шаг 1: "Direct or conjugated ≥ 1.0 mg/dL, or … above the lab's upper limit — at any total → Cholestasis, not this card: call pediatric hepatology today … biliary atresia until proved otherwise". **Потеряна метка «(expert opinion)» у порога «above the lab's upper limit»** | Там же: "… or direct or conjugated above the lab's upper limit (expert opinion) — at any total" |
