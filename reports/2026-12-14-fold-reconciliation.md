# Сверка 2026-12-14: First contact, Don't miss и Pearls → ключ alp_isolated (F-2026-12-12-1…3)

Источник «было» — HepReferenceTests/FoldedSectionsFixture.swift (alp_isolated). Все строки перенесены дословно. Слиты: info-заметка «Read GGT against the lab's range for age…» заменена дословной ловушкой о ГГТ у младенцев (смысл тот же, плюс CALIPER); заметка «Calcium, phosphate, 25-OH vitamin D, PTH, creatinine (First contact)» заменена группой orders на том же шаге; «ALP isoenzymes if GGT is equivocal» перенесён к ответу «GGT borderline for age» (клиническое ревью).

## alp_isolated

### First contact → orders

| Группа · пункт | Узел ключа |
|---|---|
| **Repeat — confirm and locate** | source · orders |
| · ALP, GGT | source · orders |
| · ALT, AST | source · orders |
| · Total and direct bilirubin | source · orders |
| **If GGT normal — bone** | bone · orders |
| · Calcium, phosphate | bone · orders |
| · 25-OH vitamin D | bone · orders |
| · PTH | bone · orders |
| · Creatinine | bone · orders |
| · ALP isoenzymes if GGT is equivocal | source → «GGT borderline for age» · исход · orders |
| **If ALP low for age** | low · orders |
| · Repeat ALP (not an EDTA or oxalate tube; not hemolyzed) | low · orders |
| · Zinc, magnesium | low · orders |
| · Pyridoxal 5'-phosphate (PLP) — off pyridoxine for 1 week | low · orders |

### Don't miss

| Было | Статус | Узел ключа |
|---|---|---|
| Cholestatic liver disease — raised GGT means liver | новое (дословно) | source · note dontmiss |
| Rickets — nutritional or hypophosphatemic | новое (дословно) | bone · note dontmiss |
| Leukemia — bone pain or limp with a normal X-ray: CBC with smear | новое (дословно) | sick → «Fever with bone pain, or refus» · исход · note dontmiss<br>sick → «Night bone pain, limp, bone sw» · исход · note dontmiss<br>bone → «Fever with bone pain, or refus» · исход · note dontmiss<br>bone → «Night bone pain, limp, swellin» · исход · note dontmiss |
| Bone tumor — night pain, limp, swelling | новое (дословно) | sick → «Night bone pain, limp, bone sw» · исход · note dontmiss<br>bone → «Night bone pain, limp, swellin» · исход · note dontmiss |
| Hypophosphatasia — ALP LOW for age, early tooth loss | новое (дословно) | low · note dontmiss |
| Zinc deficiency — lowers ALP and can hide cholestasis | новое (дословно) | low · note dontmiss |
| Acute Wilson disease — low ALP, hemolysis, jaundice | новое (дословно) | sick → «Sick and jaundiced, with hemol» · исход · note dontmiss<br>low → «Sick, jaundiced, with hemolysi» · исход · note dontmiss |

### Pearls & pitfalls

| Было | Статус | Узел ключа |
|---|---|---|
| An adult ALP range flags almost every growing child. Use the lab's range for age and sex. (pitfall) | новое (дословно) | level · note pitfall |
| GGT first: raised GGT = liver; normal GGT = bone or other (ACG 2017; BSG 2018). (pearl) | новое (дословно) | source · note pearl |
| Well toddler, ALP in the thousands, everything else normal: THI. Repeat in 3–4 months, nothing else (Gualco 2013). (pearl) | новое (дословно) | thi · note pearl |
| GGT is high in young infants and lowest through childhood (1–10 years in CALIPER) — below adult values. A GGT "normal" for an adult can be raised in a toddler (lesson 01-01; CALIPER). (pitfall) | новое (дословно) | source · note pitfall |
| Low ALP for age is never "normal". Think hypophosphatasia, zinc deficiency and, in a sick jaundiced child, Wilson disease (Khan 2024). (pitfall) | новое (дословно) | low · note pitfall |
| Hypophosphatasia with persistently low ALP: early non-traumatic loss of baby teeth (usually by age 4), root intact, is a major criterion in children; so is raised PLP (vitamin B6). Diagnosis needs 2 major, or 1 major + 2 minor. Stop pyridoxine supplements 1 week before the PLP sample (Khan 2024). (pearl) | новое (дословно) | low → «Early loss of baby teeth (usua» · исход · note pearl |
| In a cholestatic child, a "normal" ALP may be zinc deficiency. Check zinc before you trust it. (pitfall) | новое (дословно) | source → «Direct bilirubin raised, or ja» · исход · note pitfall<br>low → «Cholestasis, malnutrition or i» · исход · note pitfall |
| ALP is not a reliable marker of bile duct injury in children — a normal-for-age ALP does not exclude it. Use GGT (ESPGHAN 2025). (pitfall) | новое (дословно) | level · note pitfall |
