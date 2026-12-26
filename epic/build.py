#!/usr/bin/env python3
"""Build epic/HepVisit.html and epic/PHRASES.md from the phrase sources, after checks.
Usage: python3 epic/build.py"""
import json, re, sys
from pathlib import Path
D = Path(__file__).resolve().parent

phrases = {}
for f in ("phrases_core.txt", "phrases_topics.txt", "phrases_meds.txt"):
    for part in re.split(r"(?m)^=== ", (D / f).read_text())[1:]:
        head, text = part.split("\n", 1)
        name, group, title = [x.strip() for x in head.split("|")]
        assert name not in phrases, name
        phrases[name] = {"g": group, "t": title, "x": text.strip()}

def of(g): return [{"l": p["t"], "p": n} for n, p in phrases.items() if p["g"] == g]
def tx(*a): return [{"l": x} for x in a]

# l = text typed into the choice; p = phrase inserted after it; s = nested SmartList
lists = {
 "HEP REASON": {"multi": 0, "ru": "Причина визита (уровень 1)", "c": [
   {"l": "Abnormal liver blood tests:", "s": "HEP LABS"},
   {"l": "A finding on a scan or exam:", "s": "HEP FINDING"},
   {"l": "Checking for a liver condition:", "s": "HEP SUSPECTED"},
   {"l": "Follow-up of a known liver condition:", "s": "HEP DIAGNOSED"},
   {"l": "Care after liver transplant:", "s": "HEP TRANSPLANT"},
   {"l": "Another reason: ***"}]},
 "HEP LABS": {"multi": 0, "ru": "Изменения лабораторных показателей", "c": of("LABS")},
 "HEP FINDING": {"multi": 0, "ru": "Находка на УЗИ или осмотре", "c": of("FINDING")},
 "HEP SUSPECTED": {"multi": 0, "ru": "Подозреваемая болезнь", "c": of("SUSPECTED")},
 "HEP DIAGNOSED": {"multi": 0, "ru": "Установленный диагноз", "c": of("DIAGNOSED")},
 "HEP TRANSPLANT": {"multi": 0, "ru": "После трансплантации", "c": of("TRANSPLANT")},
 "HEP RESULTS": {"multi": 0, "ru": "Общий вывод по анализам", "c": tx(
   "All liver tests are in the normal range.",
   "The liver tests are better than last time. The plan is working.",
   "The liver tests are about the same as last time. This is stable.",
   "Some liver tests are mildly high. This is not an emergency, but we want to understand why.",
   "The liver tests are higher than last time. We are changing the plan today, as described below.",
   "Some results are not back yet. We will contact you when they are ready. If you have not heard from us in ***, please call.",
   "No new blood tests today. The numbers above are from the last test.")},
 "HEP TESTS": {"multi": 1, "ru": "Что означает каждый анализ", "c": tx(
   "- ALT and AST show irritation of liver cells. AST can also come from muscle.",
   "- GGT shows how the bile ducts are doing.",
   "- Alkaline phosphatase (ALP) comes from bile ducts and from growing bones, so it is higher in children.",
   "- Bilirubin is the yellow substance that causes jaundice. Direct bilirubin goes up when bile does not flow well.",
   "- Albumin and INR show how well the liver makes proteins. A high INR means blood clots more slowly.",
   "- Platelets help stop bleeding. A low number can mean the spleen is large.",
   "- Bile acids go up when bile does not flow well. They are linked to itching.",
   "- IgG shows how active the immune system is.",
   "- The medicine level tells us if the dose is right.",
   "- Copper in the urine tells us if Wilson disease treatment is working.",
   "- The virus level shows how much virus is in the blood.",
   "- AFP is a blood marker we use to watch for liver tumors.")},
 "HEP PLAN": {"multi": 1, "ru": "План обследования", "c": tx(
   "- No new tests now. We will watch and recheck.",
   "- Repeat blood tests to see if the numbers change.",
   "- More blood tests to look for the cause.",
   "- Ultrasound of the liver. We will tell you how long your child should not eat before it. It does not hurt and uses no radiation.",
   "- Liver stiffness scan (elastography). It checks for scarring and does not hurt. Your child should not eat before it. We will tell you for how long.",
   "- MRI of the liver or bile ducts. It uses no radiation. Some young children need sleep medicine.",
   "- Liver biopsy. We take a very small sample with a needle while your child is asleep. We will go over the risks and the preparation with you.",
   "- Genetic test. We will explain what it can and cannot show before you decide.",
   "- Endoscopy to check the veins of the food pipe while your child is asleep.",
   "- Eye exam with a special lamp.",
   "- Visit with our dietitian.",
   "- Visit with another specialist: ***",
   "- Other: ***")},
 "HEP MEDSTATUS": {"multi": 0, "ru": "Нужны ли лекарства", "c": [
   {"l": "Your child does not need any medicine for the liver right now. Please do not start vitamins, herbs or supplements for the liver without asking us."},
   {"l": "No change today. Please keep giving the same medicines.", "p": "HEPMEDS"},
   {"l": "New medicine today: ***. Please read about it below.", "p": "HEPMEDS"},
   {"l": "Dose change today: ***. Use the new dose starting ***.", "p": "HEPMEDS"},
   {"l": "Stop this medicine today: ***. Keep giving the others.", "p": "HEPMEDS"}]},
 "HEP MEDICINES": {"multi": 1, "ru": "Информация о лекарствах", "c": of("MEDS")},
 "HEP NEXT VISIT": {"multi": 0, "ru": "Когда следующий визит", "c": tx(
   "We would like to see your child again in 1 to 2 weeks.",
   "We would like to see your child again in 4 to 6 weeks.",
   "We would like to see your child again in 3 months.",
   "We would like to see your child again in 6 months.",
   "We would like to see your child again in 1 year.",
   "We would like to see your child again in ***.",
   "No regular liver visits are needed. Your child's regular doctor can follow from here. We are happy to see you again if anything changes.")},
 "HEP NEXT LABS": {"multi": 0, "ru": "Когда следующие анализы", "c": tx(
   "none needed before the next visit.",
   "about 1 week before the next visit, so we can go over the results together.",
   "in 1 to 2 weeks.", "every month.", "every 3 months.", "on this date: ***.")},
}
NOTES = {
 "HEPVISIT": "Перед сохранением замените [CLINIC PHONE] на телефон клиники. Коды анализов в @RESUFAST(...)@ у каждой больницы свои: проверьте на тестовом пациенте.",
 "HEPMEDS": "@CMED@ берёт список на момент вставки. Сначала подпишите назначения, потом вставляйте фразу.",
 "HEPRBUD": "Не выбирать при циррозе или портосистемных шунтах.",
 "HEPRMMF": "Для пациенток детородного потенциала: Mycophenolate REMS, тест на беременность, контрацепция.",
 "HEPRTMP": "Проверьте аллергию на сульфаниламиды, G6PD, возраст старше 2 месяцев, калий при приёме такролимуса или спиронолактона.",
 "HEPRCCA": "Показан при дефектах синтеза желчных кислот, не при холестазе вообще.",
 "HEPRGLP": "Текст только для еженедельного семаглутида. Проверьте возраст и показание по действующей инструкции, а также признаки расстройства пищевого поведения.",
 "HEPRPRO": "Неселективные бета-блокаторы при портальной гипертензии у детей: данных мало, решение индивидуальное.",
 "HEPRMAR": "Проверьте актуальную инструкцию: противопоказание при декомпенсации печени.",
 "HEPRODE": "Проверьте актуальную инструкцию: противопоказание при декомпенсации печени.",
 "HEPRPEN": "Проверьте аллергию на пенициллин и назначен ли пиридоксин.",
 "HEPDDIL": "Впишите название препарата вместо *** и внесите его в аллергии.",
}
for n, t in NOTES.items(): phrases[n]["n"] = t

# ---- checks ----
err = []
used = {c["p"] for l in lists.values() for c in l["c"] if "p" in c}
for n, p in phrases.items():
    if not re.fullmatch(r"HEP[A-Z0-9]{3,7}", n): err.append(f"name {n}")
    bad = {c for c in p["x"] if ord(c) > 126}
    if bad: err.append(f"{n}: non-ASCII {bad}")
    if n != "HEPVISIT" and n not in used: err.append(f"{n}: not reachable")
    for r in re.findall(r"\{(.*?)\}", p["x"]):
        if r not in lists: err.append(f"{n}: list {r}")
    need = {"MEDS": ["What it does:", "How to give it:", "Watch for:" if n != "HEPRRIF" else "Good to know:", "Tests:" if n not in ("HEPRSOF", "HEPRGLE") else "Before starting:", "Call us"],
            "LABS": ["What this is:", "What it means for your", "What we do next:"],
            "DIAGNOSED": ["What this is:", "Our goal:", "What to know:", "What we check:"]}
    need["FINDING"] = need["SUSPECTED"] = need["LABS"]
    for h in need.get(p["g"], []):
        if h.lower() not in p["x"].lower(): err.append(f"{n}: missing '{h}'")
    if p["g"] not in ("MASTER", "SHARED") and not re.search(r"(?i)\bcall\b|emergency room", p["x"]): err.append(f"{n}: no safety net")
for n, l in lists.items():
    for c in l["c"]:
        if "s" in c and c["s"] not in lists: err.append(f"{n}: nested {c['s']}")
if err: sys.exit("\n".join(err))

def grade(t):
    s = [x for x in re.split(r"[.!?:\n]+", t) if re.search("[a-z]", x)]
    w = re.findall(r"[A-Za-z']+", t)
    syl = sum(max(1, len(re.findall(r"[aeiouy]+", re.sub(r"e$", "", x.lower())))) for x in w)
    return .39 * len(w) / len(s) + 11.8 * syl / len(w) - 15.59
gs = sorted((round(grade(p["x"]), 1), n) for n, p in phrases.items())
print(f"{len(phrases)} phrases, {len(lists)} lists; reading grade median {gs[len(gs)//2][0]}, highest {gs[-3:]}")

data = json.dumps({"P": phrases, "L": lists}, ensure_ascii=False).replace("</", "<\\/")
(D / "HepVisit.html").write_text((D / "page.html").read_text().replace("/*DATA*/null", data))

def choice(c): return c["l"] + (f" .{c['p']}" if "p" in c else f" {{{c['s']}}}" if "s" in c else "")
md = ["# HEPVISIT: тексты для копирования в Epic", "",
      "Файл собирается командой `python3 epic/build.py`, руками не править. Порядок установки: [README.md](README.md).", "", "## SmartPhrases", ""]
for n, p in phrases.items():
    md += [f"### {n}", p["t"] + (f"  \n_{p['n']}_" if "n" in p else ""), "", "```text", ("" if p["g"] == "MASTER" else "\n") + p["x"], "```", ""]
md += ["## SmartLists", ""]
for n, l in lists.items():
    md += [f"### {n}", f"{l['ru']}. {'Multiple Select: включить, Connection Logic: Paragraph' if l['multi'] else 'Один ответ'}", "", "```text", *[choice(c) for c in l["c"]], "```", ""]
(D / "PHRASES.md").write_text("\n".join(md))
