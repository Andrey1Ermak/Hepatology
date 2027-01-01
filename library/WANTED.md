# Нужные полные тексты

> Файл генерируется командой `python3 tools/library.py render` из `library/catalog.json` — руками не править.
> Как отдать документ — `library/README.md`. Коротко: положи PDF в `library/inbox/` (имя любое) и скажи Claude Code в проекте `/library`.

**Нужно:** 4 (P1: 1, P2: 2, P3: 1) · **Получено, ждёт конспекта:** 0 · **Конспект готов:** 2 · **Учтено в приложении:** 15

## Срочно (P1) — блокирует ближайшие задачи

| Документ | Где взять | Что нужно найти | Для чего |
|---|---|---|---|
| **Socha P et al. EASL-ERN Clinical Practice Guidelines on Wilson's disease. J Hepatol 2025;82:690-728** <br>`easl_ern_2025_wilson` | [doi:10.1016/j.jhep.2024.11.007](https://doi.org/10.1016/j.jhep.2024.11.007) (Europe PMC 2027-01-01: закрыт; сайт журнала — 403) | Для калькулятора c_leipzig и карточки wilson (сборка на этой неделе): (1) таблица шкалы Лейпцига в EASL–ERN 2025 — изменились ли пункты, баллы или границы (≥ 4 / 3 / ≤ 2 или ≥ 4 / 2–3 / 0–1), добавлена ли REC как пункт шкалы; (2) порог REC (> 15 %?) и для кого; (3) формулировки: фаза двух вариантов (генотип обоих родителей), VUS; (4) показания к трансплантации при ОПН (энцефалопатия сама по себе? модифицированные King's / New Wilson Index ≥ 11); (5) целевая медь мочи на цинке и хелаторах; (6) скрининг семьи — только генетика или плюс биохимия. Номера рекомендаций и страницы. | `c_leipzig`, `wilson`, `D-2027-01-01-1` |

## Нужно (P2) — проверка уже опубликованного или карточки ближайших блоков

| Документ | Где взять | Что нужно найти | Для чего |
|---|---|---|---|
| **AASLD AST NASPGHAN Practice Guideline on pediatric liver transplantation: Posttransplant management. Liver Transpl 2026** <br>`aasld_ast_naspghan_2026_post_lt` | [doi:10.1097/LVT.0000000000000939](https://doi.org/10.1097/LVT.0000000000000939) (Europe PMC 2027-01-01: закрыт (PMID 42329162)) | Для фраз Epic HEPTXOK и HEPTXHI и будущей карточки post_lt: (1) живые вакцины после трансплантации (MMR, ветряная оспа) — запрет или допускаются у отобранных детей, сроки; вакцинация членов семьи (в т. ч. назальный грипп); (2) несоблюдение режима как причина позднего отторжения — формулировка и цифры; (3) защита от солнца, стоматолог, пищевая безопасность; (4) что контролировать при плановом визите (уровень такролимуса — утренняя доза после забора, почки, EBV/CMV, АД, рост); (5) при каких симптомах звонить или ехать в ED (лихорадка, контакт с ветрянкой/корью); (6) причины повышения печёночных проб и первые шаги (допплер, биопсия). Номера рекомендаций и страницы. | `post_lt`, `HEPTXOK`, `HEPTXHI` |
| **Ferenci P et al. Diagnosis and phenotypic classification of Wilson disease. Liver Int 2003;23:139-142** <br>`ferenci_2003_leipzig` | [doi:10.1034/j.1600-0676.2003.00824.x](https://doi.org/10.1034/j.1600-0676.2003.00824.x) (Europe PMC 2027-01-01: закрыт) | Исходная таблица шкалы Лейпцига: точные формулировки границ суммы (во вторичных источниках то «≥ 4 established / 3 possible / ≤ 2 very unlikely» (EASL 2012), то «≥ 4 highly likely / 2–3 probable / 0–1 unlikely»); какую ВГН меди мочи и печени имели в виду авторы; сноски к пунктам (холестаз, острый гепатит, роданин). | `c_leipzig`, `D-2027-01-01-1` |

## Желательно (P3) — уточнения и будущие карточки

| Документ | Где взять | Что нужно найти | Для чего |
|---|---|---|---|
| **Roper D et al. Laboratory diagnosis of G6PD deficiency. A British Society for Haematology Guideline. Br J Haematol 2020;189:24-38** <br>`bsh_2020_g6pd` | [doi:10.1111/bjh.16366](https://doi.org/10.1111/bjh.16366) (Europe PMC 2026-12-28: закрыт) | Через сколько после гемолиза и после трансфузии повторять активность G6PD (во вторичных источниках «2–3 месяца» / «несколько недель»); какой метод рекомендуют для гетерозиготных девочек (количественный, цитохимия, ДНК); есть ли отдельные указания для новорождённых | `unconj_bili`, `D-2026-12-26-1` |

## Конспект готов — ждёт внесения в приложение

- `easl_2025_vascular` · EASL Clinical Practice Guidelines on vascular diseases of the liver. J Hepatol 2026;84:399-456 — [конспект](notes/easl_2025_vascular.md) · 2026-11-24
- `squires_2014_lt_eval` · Squires RH, Ng V, Romero R, et al. Evaluation of the pediatric patient for liver transplantation: 2014 practice guideline by AASLD, AST and NASPGHAN. Hepatology 2014;60:362-398 — [конспект](notes/squires_2014_lt_eval.md) · 2026-11-24

## Учтено в приложении

- `aap_2022_hyperbili` · Kemper AR et al. Clinical Practice Guideline Revision: Management of Hyperbilirubinemia in the Newborn Infant 35 or More Weeks of Gestation (AAP). Pediatrics 2022;150:e2022058859 — [конспект](notes/aap_2022_hyperbili.md) · 2026-11-21
- `aap_2025_ba_primary_care` · Harpavat S et al. Guidance for the Primary Care Provider in Identifying Infants With Biliary Atresia by 2-4 Weeks of Life: Clinical Report (AAP). Pediatrics 2025;155:e2024070077 — [конспект](notes/aap_2025_ba_primary_care.md) · 2026-12-19
- `aasld_2025_masld_peds` · Xanthakos SA et al. AASLD Practice Statement on pediatric MASLD. Hepatology 2025;82:1352-1394 — [конспект](notes/aasld_2025_masld_peds.md) · 2026-12-27
- `aasld_2026_expo_biopsy` · Verna EC et al. AASLD EXPO: Liver biopsy. Hepatology 2026 — [конспект](notes/aasld_2026_expo_biopsy.md) · 2026-11-28
- `aasld_ast_naspghan_2026_lt_eval` · Martinez M et al. AASLD/AST/NASPGHAN Practice Guideline on pediatric liver transplantation: candidate evaluation. Hepatology 2026 — [конспект](notes/aasld_ast_naspghan_2026_lt_eval.md) · 2026-12-20
- `baveno_viii_2026` · Baveno VIII Faculty. Baveno VIII — Advancing consensus in portal hypertension. J Hepatol 2026;85:993-1018 — [конспект](notes/baveno_viii_2026.md) · 2026-12-31
- `colantonio_2012_caliper` · Colantonio DA et al. Closing the gaps in pediatric laboratory reference intervals: a CALIPER database of 40 biochemical markers. Clin Chem 2012;58:854-868 — [конспект](notes/colantonio_2012_caliper.md) · 2026-11-26
- `emerick_1999_alagille` · Emerick KM et al. Features of Alagille syndrome in 92 patients: frequency and relation to prognosis. Hepatology 1999;29:822-829 — [конспект](notes/emerick_1999_alagille.md) · 2026-12-19
- `fighs_2025_infant_cholestasis` · Chen HL, Taylor SA, Lee WS, et al. Diagnostic approaches for infants with cholestatic liver diseases: FIGHS position paper. J Pediatr Gastroenterol Nutr 2025;81:1360-1377 — [конспект](notes/fighs_2025_infant_cholestasis.md) · 2026-12-21
- `grieve_2013_apri` · Grieve A, Makin E, Davenport M. APRi in infants with biliary atresia: prognostic value at presentation. J Pediatr Surg 2013;48:789-795 — [конспект](notes/grieve_2013_apri.md) · 2026-12-12
- `iorio_2005` · Iorio R et al. Hypertransaminasemia in childhood as a marker of genetic liver disorders. J Gastroenterol 2005;40:820-826 — [конспект](notes/iorio_2005.md) · 2026-11-27
- `japan_2026_ba` · Okubo R, Kuroda T, Abukawa D, et al. Clinical Practice Guidelines for Biliary Atresia in Japan, 2nd Edition. J Hepatobiliary Pancreat Sci 2026 — [конспект](notes/japan_2026_ba.md) · 2026-12-30
- `loomba_2026_aatd_consensus` · Loomba R et al. Multi-Society Expert Panel Consensus Guidance Regarding Clinical Assessment and Clinical Trial Endpoints in Adults with AATD-Associated Liver Disease (AGA/AASLD/EASL/Alpha-1 Foundation). Gastroenterology 2026;170(4):829-842 — [конспект](notes/loomba_2026_aatd_consensus.md) · 2026-12-23
- `naspghan_2022_palf` · Squires JE et al. NASPGHAN position paper on pediatric acute liver failure. JPGN 2022;74:138-158 — [конспект](notes/naspghan_2022_palf.md) · 2026-12-28
- `naspghan_espghan_2017_nc` · Fawaz R et al. Guideline for the Evaluation of Cholestatic Jaundice in Infants (NASPGHAN/ESPGHAN). JPGN 2017;64:154-168 — [конспект](notes/naspghan_espghan_2017_nc.md) · 2026-11-21
