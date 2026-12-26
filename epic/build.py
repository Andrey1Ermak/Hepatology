#!/usr/bin/env python3
"""Build and track the Epic SmartPhrase set. Standard library only.

  python3 epic/build.py                       build; fails if a text changed and no --note is given
  python3 epic/build.py --note "why" [--safety]   build and log every changed phrase or list
  python3 epic/build.py --check               CI: fail if generated files are stale
  python3 epic/build.py status                review queue: what changed in the project, what is unverified
  python3 epic/build.py reviewed NAME...      compared with the linked cards, drafts and notes
  python3 epic/build.py verified NAME... --source "label or guideline, year"
"""
import argparse, datetime, hashlib, json, re, sys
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


# ---- tracking ----
A = argparse.ArgumentParser()
A.add_argument("cmd", nargs="*"); A.add_argument("--note"); A.add_argument("--source")
A.add_argument("--safety", action="store_true"); A.add_argument("--check", action="store_true")
a = A.parse_args(); cmd, names = (a.cmd or ["build"])[0], a.cmd[1:]
if cmd not in ("build", "status", "reviewed", "verified"): sys.exit(f"unknown command {cmd}")
ROOT, REG = D.parent, D / "registry.json"
reg = json.loads(REG.read_text()); items, today = reg["items"], datetime.date.today().isoformat()
sha = lambda b: hashlib.sha1(b).hexdigest()[:10]
C = "ios/HepReference/HepReference/Content/"

def linked(n):
    """Project files a phrase depends on -> hash of their current content."""
    fs = [ROOT / x for c in reg["links"][n] for x in (f"drafts/{c}.md", f"{C}Cards/{c}.json", f"{C}Keys/{c}.json")]
    return {str(f.relative_to(ROOT)): sha(f.read_bytes()) for f in fs if f.exists()}

if set(reg["links"]) != set(phrases): sys.exit(f"registry.json links: {set(reg['links']) ^ set(phrases)}")
now = {**{n: sha(p["x"].encode()) for n, p in phrases.items()},
       **{n: sha(json.dumps(l, sort_keys=True).encode()) for n, l in lists.items()}}
changed = [n for n in now if items.get(n, {}).get("sha") != now[n]]
if changed and a.check: sys.exit(f"epic: untracked text changes {changed}; run python3 epic/build.py --note")
if changed and cmd != "build": sys.exit(f"build first: {changed}")
if [n for n in changed if n in items] and not a.note: sys.exit(f"changed {changed}: add --note")
for n in changed:
    it = items.setdefault(n, {"rev": 0, "log": []})
    it["rev"] += 1; it["sha"] = now[n]; it.pop("verified", None)  # a new text needs a new source check
    it["log"].append({"rev": it["rev"], "date": today, "note": a.note or "First version", **({"safety": True} if a.safety else {})})
for n in names:
    if n not in phrases: sys.exit(f"unknown phrase {n}")
    items[n]["seen"], items[n]["seen_on"] = linked(n), today
    if cmd == "verified":
        if not a.source: sys.exit("verified needs --source")
        items[n]["verified"] = {"date": today, "source": a.source}
if not a.check: REG.write_text(json.dumps(reg, ensure_ascii=False, indent=1) + "\n")

if cmd == "status":
    new, never, wait = [], [], []
    for n in phrases:
        cur, seen = linked(n), items[n].get("seen")
        if not reg["links"][n]: continue
        if not cur: wait.append(n)
        elif seen is None: never.append(n)
        elif cur != seen: new.append(f"{n}: " + ", ".join(sorted(f for f in cur.keys() | seen.keys() if cur.get(f) != seen.get(f))))
    un = [n for n in phrases if reg["links"][n] and "verified" not in items[n]]
    un.sort(key=lambda n: (reg["first"].index(n) if n in reg["first"] else 99, not n.startswith("HEPR")))
    old = [n for n in phrases if items[n].get("verified", {}).get("date", "9") < (datetime.date.today() - datetime.timedelta(182)).isoformat()]
    print(f"PROJECT CHANGED SINCE LAST REVIEW ({len(new)}):", *new, sep="\n  ")
    print(f"NEVER COMPARED WITH THE PROJECT ({len(never)}):", " ".join(never))
    print(f"NOT VERIFIED AGAINST A SOURCE, in order ({len(un)}):", " ".join(un))
    print(f"VERIFIED OVER 6 MONTHS AGO ({len(old)}):", " ".join(old))
    print(f"NO PROJECT MATERIAL YET ({len(wait)}):", " ".join(wait))
    sys.exit()

for n in phrases:
    phrases[n]["r"] = items[n]["rev"]
    if items[n]["rev"] > 1: phrases[n]["u"] = items[n]["log"][-1]["note"]
    if "verified" in items[n]: phrases[n]["v"] = items[n]["verified"]
for n in lists: lists[n]["r"] = items[n]["rev"]

stale = []
def out(name, text):
    f = D / name
    if a.check:
        if not f.exists() or f.read_text() != text: stale.append(name)
    else: f.write_text(text)

data = json.dumps({"P": phrases, "L": lists}, ensure_ascii=False).replace("</", "<\\/")
out("HepVisit.html", (D / "page.html").read_text().replace("/*DATA*/null", data))

def choice(c): return c["l"] + (f" .{c['p']}" if "p" in c else f" {{{c['s']}}}" if "s" in c else "")
md = ["# HEPVISIT: тексты для копирования в Epic", "",
      "Файл собирается командой `python3 epic/build.py`, руками не править. Порядок установки: [README.md](README.md).", "", "## SmartPhrases", ""]
for n, p in phrases.items():
    md += [f"### {n}", p["t"] + f" · версия {p['r']} · " + (f"сверено {p['v']['date']}: {p['v']['source']}" if "v" in p else "с первоисточником не сверено") + (f"  \n_{p['n']}_" if "n" in p else ""), "", "```text", ("" if p["g"] == "MASTER" else "\n") + p["x"], "```", ""]
md += ["## SmartLists", ""]
for n, l in lists.items():
    md += [f"### {n}", f"{l['ru']}. {'Multiple Select: включить, Connection Logic: Paragraph' if l['multi'] else 'Один ответ'}", "", "```text", *[choice(c) for c in l["c"]], "```", ""]
out("PHRASES.md", "\n".join(md) + "\n")

log = sorted(((e["date"], n, e) for n, it in items.items() for e in it["log"] if e["rev"] > 1), key=lambda x: (x[0], x[1]), reverse=True)
ch = ["# Что перевставить в Epic", "", "Epic сам не обновляется: откройте фразу или список с этим именем и замените текст на новый из [PHRASES.md](PHRASES.md).",
      "Файл собирается командой `python3 epic/build.py`, руками не править.", ""]
day = None
for d, n, e in log:
    if d != day: ch += ["", f"## {d}", ""]; day = d
    ch.append(f"- {'**СРАЗУ** · ' if e.get('safety') else ''}`{n}` (версия {e['rev']}): {e['note']}")
if not log: ch.append("Изменений пока нет.")
out("CHANGES.md", "\n".join(ch) + "\n")
if stale: sys.exit(f"epic: stale {stale}; run python3 epic/build.py")

