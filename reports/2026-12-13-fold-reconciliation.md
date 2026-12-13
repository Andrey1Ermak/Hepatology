# Сверка 2026-12-13: First contact, Don't miss и Pearls → ключ (F-2026-12-12-1…3)

Таблица построена по ключам после переноса; источник «было» — заморожен в `HepReferenceTests/FoldedSectionsFixture.swift`. Статус: **новое** — строка поставлена в узел дословно; **уже было** — факт уже стоял в ключе; **дополнено** — объединено с существующей заметкой, проверяемые фрагменты перечислены.

## ast_isolated

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Repeat — clean venipuncture, ≥ 7 days without strenuous exercise (longer after heavy training)** | isolated · orders |
| · AST, ALT | isolated · orders |
| · Creatine kinase (CK) | isolated · orders |
| · LDH | isolated · orders<br>macro · orders |
| · GGT, ALP; total and direct bilirubin | isolated · orders |
| · CBC with reticulocyte count | isolated · orders |
| · TSH, free T4 | isolated · orders |
| **If anemia or jaundice** | ck_normal → «Anemia, high reticulocytes or » · исход · orders<br>sick → «Pallor, jaundice or dark urine» · исход · orders |
| · Haptoglobin | ck_normal → «Anemia, high reticulocytes or » · исход · orders<br>sick → «Pallor, jaundice or dark urine» · исход · orders |
| · Direct antiglobulin test (DAT) | ck_normal → «Anemia, high reticulocytes or » · исход · orders<br>sick → «Pallor, jaundice or dark urine» · исход · orders |
| · Blood film | ck_normal → «Anemia, high reticulocytes or » · исход · orders<br>sick → «Pallor, jaundice or dark urine» · исход · orders |
| **If CK, LDH and hemolysis screen are normal** | macro · orders |
| · AST in both parents | macro · orders |
| · Polyethylene glycol (PEG) precipitation of AST — ask the lab | macro · orders |
| · AST electrophoresis if PEG is equivocal | macro · orders |

### Don't miss

| Было | Статус | Узел ключа (по фрагментам) |
|---|---|---|
| Duchenne or Becker muscular dystrophy — boy with high AST: CK before any liver test | новое | ck · note dontmiss |
| Rhabdomyolysis — dark urine, muscle pain; check creatinine and potassium | уже было / дополнено | sick · answer «Dark or cola urine, muscle pain, swellin»<br>sick → «Dark or cola urine, muscle pai» · исход |
| Cardiac injury — myocarditis | новое | sick → «Heart failure, fainting, or ch» · исход · note dontmiss<br>sick → «New murmur or chest pain, othe» · исход · note dontmiss |
| Hemolysis — including Coombs-negative hemolysis of acute Wilson disease | уже было / дополнено | sick · answer «Coombs-negative hemolysis with jaundice »<br>sick → «Coombs-negative hemolysis with» · исход<br>sick → «Coombs-negative hemolysis with» · исход · note pearl<br>sick → «Pallor, jaundice or dark urine» · исход · note crit |
| Hypothyroidism — TSH | уже было / дополнено | ck_high · answer «High TSH, low free T4»<br>ck_normal · answer «High TSH, low free T4»<br>isolated · orders |
| Advanced liver disease — AST above ALT with low platelets or a large spleen | новое | isolated · note dontmiss |

### Pearls & pitfalls

| Было | Статус | Узел ключа (по фрагментам) |
|---|---|---|
| High AST in a boy: CK before any liver test or biopsy. Duchenne can present as a "liver" problem (McMillan 2011). (pitfall) | уже было / дополнено | isolated · note pitfall |
| PEG precipitation screens for macro-AST: < 67.1% precipitable makes it very unlikely, > 82.2% very likely; in between, ask for electrophoresis (Caropreso 2009). (pearl) | новое | macro · note pearl |
| Macro-AST is harmless and often lifelong. Check the parents' AST — familial forms are common (Kulecka 2017). (pearl) | новое | macro · note pearl |
| A hemolyzed or difficult draw raises AST, LDH and potassium. Redraw before you investigate (Lippi 2006). (pitfall) | уже было / дополнено | isolated · note pitfall |
| In adults, weightlifting raised AST and ALT for at least 7 days (Pettersson 2008). Ask about sport; repeat after ≥ 7 days of rest, longer after heavy training. (pitfall) | уже было / дополнено | ck_high → «Recent strenuous exercise or m» · исход<br>isolated · note pitfall<br>isolated · orders |
| GLDH stays normal in muscular dystrophy and rises with true liver injury (Schomaker 2020) — useful where available. (pearl) | новое | ck_high · note pearl |
| In a jaundiced, sick child, AST far above ALT with a low ALP and Coombs-negative hemolysis suggests acute Wilson disease. A negative ratio does not exclude it (Korman 2008). (pearl) | новое | sick → «Coombs-negative hemolysis with» · исход · note pearl |

## alt_elevated

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Repeat — confirm in 2–4 weeks** | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders |
| · ALT, AST, GGT, ALP | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>child_weigh · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_weigh · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Total and direct bilirubin | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders |
| · Creatine kinase (CK) | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders |
| · INR, albumin | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>child_weigh · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_weigh · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Infant: glucose | infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders |
| **Tier 1 — persistent rise** | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · ALT, AST, GGT, ALP; total and direct bilirubin | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · INR, albumin, CBC with platelets, glucose | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · CK | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>child_weigh · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_weigh · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Tissue transglutaminase IgA (tTG-IgA) + total IgA (only if eating gluten) | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · TSH, free T4 | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · HBsAg, anti-HCV (infant: HCV RNA if the mother is HCV-positive) | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · EBV serology (VCA); CMV (infant: PCR); HAV IgM if acute | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · IgG, ANA, smooth muscle antibody (SMA), anti-liver-kidney microsomal type 1 (anti-LKM1) | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Ceruloplasmin (age ≥ 3 y) | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Alpha-1 antitrypsin (A1AT) level + phenotype | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Fasting lipids | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · Abdominal ultrasound | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| **Focused panel — teen with obesity or metabolic risk, ALT < 2 × ULN** | teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders |
| · ALT, AST, GGT, ALP; total and direct bilirubin | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · INR, albumin, CBC with platelets | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · CK | child_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>child_weigh · orders<br>infant_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>infant_weigh · orders<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · tTG-IgA + total IgA | teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders |
| · TSH | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · HBsAg, anti-HCV | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · IgG, ANA, SMA | teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders |
| · Ceruloplasmin | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| · A1AT level + phenotype | teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders |
| · Fasting lipids, glucose or HbA1c | teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders |
| · Abdominal ultrasound | child_weigh · orders<br>infant_weigh · orders<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Obesity or metabolic risk, ALT» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |

### Don't miss

| Было | Статус | Узел ключа (по фрагментам) |
|---|---|---|
| Acetaminophen — including repeated supratherapeutic dosing and self-harm: level now | уже было / дополнено | child_sick · answer «Possible acetaminophen ingestion with a »<br>child_sick · note crit<br>infant_sick · answer «Possible acetaminophen ingestion with a »<br>infant_sick · note crit<br>neo_sick · note crit<br>teen_sick · answer «Possible acetaminophen ingestion with a »<br>teen_sick · note crit |
| Wilson disease — usually from age 3, rarely younger; treatable. Low ALP or Coombs-negative hemolysis in a sick child: think acute Wilson | новое | child_sick · note dontmiss<br>teen_sick · note dontmiss |
| Autoimmune hepatitis — modest ALT with high IgG; autoantibodies can be negative | новое | child_tiers · note dontmiss<br>infant_weigh · note dontmiss<br>teen_tiers · note dontmiss |
| Muscular dystrophy — boy with ALT and AST up: CK before any liver workup | уже было / дополнено | child_test · note pitfall<br>infant_test · note pitfall<br>teen_test · note pitfall |
| Celiac disease — tTG-IgA with total IgA | уже было / дополнено | child_weigh · note<br>child_weigh · orders<br>infant_weigh · orders<br>teen_weigh · note<br>teen_weigh → «No, or ALT ≥ 2 × ULN or rising» · исход · orders<br>teen_weigh → «Suspected MASLD with ALT ≥ 150» · исход · orders |
| Chronic HBV or HCV — ALT can be normal | новое | child_tiers · note dontmiss<br>infant_weigh · note dontmiss<br>teen_tiers · note dontmiss |
| Drugs and supplements — ask directly | уже было / дополнено | child_test · note warn<br>infant_test · note warn |
| A1AT deficiency — the level alone can be falsely normal in an acute-phase response | новое | child_tiers · note dontmiss<br>infant_weigh · note dontmiss<br>teen_tiers · note dontmiss |
| Infants: congenital infection (CMV, HSV), metabolic disease, gestational alloimmune liver disease (GALD) | новое | infant_weigh · note dontmiss<br>neo_picture · note dontmiss |

### Pearls & pitfalls

| Было | Статус | Узел ключа (по фрагментам) |
|---|---|---|
| From age 11, read ALT against 26 U/L (boys) or 22 U/L (girls), whatever the lab prints. AASLD applies these from age 10. (pearl) | новое | teen_test · note pearl |
| Repeat, but not twice — the second abnormal result starts the workup. (pearl) | новое | child_repeat · note pearl<br>infant_repeat · note pearl<br>teen_repeat · note pearl |
| Raised ALT and AST in a boy: check CK before any liver test or biopsy. Duchenne diagnosis was delayed by a liver workup in 6 boys (McMillan 2011). (pitfall) | уже было / дополнено | child_test · note pitfall<br>infant_test · note pitfall<br>teen_test · note pitfall |
| In adults, weightlifting raised ALT and AST for at least 7 days (Pettersson 2008). Ask about exercise; repeat after ≥ 7 days, ideally 2 weeks, of rest. (pitfall) | уже было / дополнено | child_level → «Well · ALT < 5 × ULN · no red » · исход · note pitfall<br>teen_level → «Well · ALT < 5 × ULN · no red » · исход · note pitfall |
| Falling ALT with rising INR and bilirubin = loss of liver mass, not recovery. (pearl) | новое | child_repeat · note pitfall<br>infant_repeat · note pitfall<br>teen_repeat · note pitfall |
| In jaundice, a low ALP is a red flag. ALP:bilirubin < 4 and AST:ALT > 2.2 each had 94% sensitivity for acute Wilson failure in a mixed adult–pediatric cohort (Korman 2008). In 40 children with Wilson liver failure, sensitivity fell to 32.5% (ALP:bilirubin < 4) and 77.5% (AST:ALT ≥ 1.85) (Yasmin 2022). A negative ratio does not exclude Wilson. (pearl) | новое | child_sick · note pearl<br>teen_sick · note pearl |
| A normal ALT in a child with obesity is not a normal liver if the lab ULN is 40 U/L or more. (pitfall) | новое | child_test · note pitfall<br>teen_test · note pitfall |
| Isolated AST with normal ALT and CK → macro-AST. (pearl) | уже было / дополнено | child_test · answer «Isolated AST with normal ALT and CK»<br>child_test → «Isolated AST with normal ALT a» · исход<br>infant_test · answer «Isolated AST with normal ALT and CK»<br>infant_test → «Isolated AST with normal ALT a» · исход<br>teen_test · answer «Isolated AST with normal ALT and CK»<br>teen_test → «Isolated AST with normal ALT a» · исход |

## Изменения формулировок

- ast_isolated: шаг `ck` — заметка «Repeat AST and ALT with CK, LDH, CBC…, TSH and free T4 (First contact)» → «Read CK, LDH, CBC with reticulocytes, TSH and free T4 on the repeat (orders under "Is it really isolated?")»; панель повтора — в `orders` шага `isolated`. Заметки шага `macro`: «Check AST in both parents…» и «Ask the lab for PEG…; electrophoresis confirms» заменены `orders` + жемчужинами (Kulecka 2017, Caropreso 2009). Предупреждение о гемолизе пробы (warn) объединено с ловушкой Lippi 2006; ловушка про упражнения — с заметкой «No strenuous exercise…». К ловушке Duchenne добавлено «— even if ALT is raised too» (рецензент: подтверждается McMillan 2011, Schomaker 2020).
- alt_elevated: из текстов исходов убраны «(First contact)» и «see Don't miss and the linked cards» (→ «Manage the cause»); у teen_weigh ответ «No, or ALT ≥ 2 × ULN…» получил исход «Full tier 1 panel» с orders; заметка «…adding anti-LKM1» → «(includes anti-LKM1)». Заметка «No strenuous exercise…» на исходах повтора → ловушка Pettersson 2008 (у младенца убрана — неприменима). «New drug or supplement…» для младенца и ребёнка дополнено «Ask directly about drugs and supplements.». «Falling ALT…» — pearl → pitfall (D-2026-12-13-2).
- Вопросов к автору нет: каждая строка нашла узел.
