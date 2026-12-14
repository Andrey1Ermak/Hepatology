#!/usr/bin/env python3
"""Static print reference of every decision key (F-2026-12-06-2, D-2026-12-07-1).

The app shows a key one question at a time. This tool lays the whole key out
at once — every step numbered, every answer pointing to the next step number
or to its outcome — as a light, printable PDF in the lesson style (§12).

It is built from the same JSON the app ships (Content/Cards, Content/Keys,
Registry/guidelines.json), never drawn by hand, so print and app cannot drift.

    python3 tools/print_keys.py            # rebuild PDFs whose content changed
    python3 tools/print_keys.py --force    # rebuild everything
    python3 tools/print_keys.py --check    # exit 1 if any PDF is stale or missing (CI)
    python3 tools/print_keys.py --html DIR # write the HTML only (no Chrome needed)

Output: print/keys/<card_id>.pdf, print/HepReference-keys.pdf and
print/keys/manifest.json (sha256 of each page's HTML — the staleness check
compares content, not PDF bytes, which carry timestamps). PDFs are rendered
with headless Google Chrome (`CHROME` overrides the path).
"""
import hashlib
import html
import json
import os
import re
import signal
import subprocess
import sys
import tempfile
import time
from collections import deque
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONTENT = ROOT / "ios/HepReference/HepReference/Content"
CALC_REGISTRY = ROOT / "ios/HepReference/HepReference/Calculators/NumericCalcRegistry.swift"
OUT = ROOT / "print"
KEYS_OUT = OUT / "keys"
MANIFEST = KEYS_OUT / "manifest.json"
COMBINED = "HepReference-keys"
CHROME = os.environ.get("CHROME", "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome")

# CardCategory.homeOrder and displayName (Models/CardCategory.swift).
CATEGORIES = [
    ("jaundice", "Jaundice & Cholestasis"), ("labs", "Abnormal Liver Tests"),
    ("acute", "Acute Liver Illness"), ("organomegaly", "Big Liver or Spleen"),
    ("portal", "Portal Hypertension"), ("mass", "Mass, Ducts & Gallbladder"),
    ("disease", "Suspected Disease"), ("special", "Special Populations"), ("ref", "Reference"),
]
ROMAN = ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X"]

# Pill kinds: PathwayStyle tier colors (§12.2 light); labels are short print forms of
# PillKind.spokenUrgency ("Urgent: admit or emergency" → "Admit / ED").
PILL = {
    "picu": ("Most urgent", "#B22222", "#FFFFFF"),
    "floor": ("Admit / ED", "#1B355E", "#FFFFFF"),
    "step": ("Same day", "#D97A0B", "#1A1A1A"),
    "dc": ("Outpatient", "#1E7A33", "#FFFFFF"),
}
NOTE_TINT = {"crit": ("#B22222", "#F6D2D2"), "warn": ("#D97A0B", "#FBEFBE"), "info": ("#1B355E", "#DCE6F1")}


def load(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def esc(s):
    """Escape for HTML; drop the in-app phone markup [m]…[/m] and backticks;
    **bold** prints bold, as the app renders it (CardMarkup.swift)."""
    text = html.escape(re.sub(r"\[/?m\]", "", s or "").replace("`", ""))
    return re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", text)


def calc_titles():
    titles = {}
    src = CALC_REGISTRY.read_text(encoding="utf-8")
    for cid, title in re.findall(r'case "([a-z0-9_]+)": "([^"]+)"', src):
        titles.setdefault(cid, title)
    for sub in ("Calculators", "ScoreCalcs"):
        for p in sorted((CONTENT / sub).glob("*.json")):
            d = load(p)
            titles.setdefault(d.get("id", p.stem), d.get("title") or p.stem)
    return titles


def cards_with_keys():
    """(card, [key ids]) in manifest order — the order of the app."""
    manifest = load(CONTENT / "manifest.json")
    out = []
    for entry in manifest:
        card = load(CONTENT / "Cards" / f"{entry['id']}.json")
        ids = [b["key_id"] for b in card.get("blocks", []) if b.get("t") == "key"]
        if len(ids) > 1:
            # Step numbers restart at 1 per key; two keys on one sheet would clash.
            sys.exit(f"print_keys: {entry['id']} has {len(ids)} keys — one sheet numbers one key")
        if ids:
            out.append((card, ids))
    return out


GENERIC_SOCIETIES = {"study", "review", "systematic review", "cochrane review", "cohort study", "meta-analysis",
                     "registry", "randomized trial"}
PARTICLES = {"van", "von", "de", "der", "den", "di", "da", "du", "le", "la"}


def short_label(g):
    """Registry.swift Guideline.shortLabel: first author for a single paper filed under a study type."""
    kind = g["society"].lower()
    if kind in GENERIC_SOCIETIES or kind.startswith("study ") or kind.startswith("rct"):
        words = [re.match(r"[^,.]*", w).group(0) for w in g.get("citation", "").split()]
        lead = []
        for w in words:
            if w not in PARTICLES:
                break
            lead.append(w)
        if len(words) > len(lead):
            name = words[len(lead)]
            if name and name[0].isupper() and len(name) > 1:
                return f"{' '.join(lead + [name])} {g['year']}"
    return f"{g['society']} {g['year']}"


def source_line(card, guidelines):
    """Card+Sources.swift: Guideline.shortLabel, unique in order; oldest 'checked' month."""
    by_id = {g["id"]: g for g in guidelines}
    srcs = [by_id[g] for g in card.get("guidelines", []) if g in by_id]
    labels = []
    for g in srcs:
        label = short_label(g)
        if label not in labels:
            labels.append(label)
    line = " · ".join(labels) if labels else card.get("code", "")
    months = [g.get("checked", "") for g in srcs]
    checked = None
    if months and all(re.fullmatch(r"\d{4}-(0[1-9]|1[0-2])", m) for m in months):
        y, m = min(months).split("-")
        checked = f"Checked {m}/{y}"
    return line, checked


def numbering(key):
    """Breadth-first step numbers from the start, so 'go to' always points forward."""
    steps = {s["id"]: s for s in key["steps"]}
    order, seen, q = [], {key["start"]}, deque([key["start"]])
    while q:
        sid = q.popleft()
        order.append(sid)
        for o in steps[sid]["options"]:
            n = o.get("next")
            if n and n not in seen and n in steps:
                seen.add(n)
                q.append(n)
    return order, {sid: i + 1 for i, sid in enumerate(order)}


def link_html(obj, cards, calcs):
    parts = []
    if obj.get("link_card_id"):
        cid = obj["link_card_id"]
        parts.append(f'<span class="xref">▸ card: {esc(cards.get(cid, cid))}</span>')
    if obj.get("link_calc_id"):
        cid = obj["link_calc_id"]
        # The app titles the button with link_label (DecisionKeyBlockView); fall back to the calculator's name.
        parts.append(f'<span class="xref">▸ calculator: {esc(obj.get("link_label") or calcs.get(cid, cid))}</span>')
    return "".join(parts)


# Note kinds folded in from the old sections (F-2026-12-12-2/-3): a tag before the text.
NOTE_TAG = {"dontmiss": "Don't miss", "pearl": "Pearl", "pitfall": "Pitfall"}


def notes_html(notes, cards, calcs):
    out = []
    for n in notes:
        k = n.get("k")
        cls = f' class="note {k}"' if k in NOTE_TINT or k in NOTE_TAG else ' class="note"'
        tag = f'<b class="ntag">{NOTE_TAG[k]}:</b> ' if k in NOTE_TAG else ""
        out.append(f"<li{cls}>{tag}{esc(n['text'])}{link_html(n, cards, calcs)}</li>")
    return f'<ul class="notes">{"".join(out)}</ul>' if out else ""


def orders_html(groups):
    """Orders of a step or outcome (F-2026-12-12-1): one line per group."""
    if not groups:
        return ""
    rows = "".join(
        f'<li><b>{esc(g["label"])}:</b> {"; ".join(esc(i) for i in g["items"])}</li>' for g in groups
    )
    return f'<div class="orders"><span class="otag">Orders</span><ul>{rows}</ul></div>'


def key_html(key, cards, calcs):
    order, num = numbering(key)
    steps = {s["id"]: s for s in key["steps"]}
    came_from = {}
    for sid in order:
        for j, o in enumerate(steps[sid]["options"]):
            n = o.get("next")
            if n:
                came_from.setdefault(n, []).append(f"{num[sid]}{chr(97 + j)}")
    blocks = []
    for sid in order:
        s = steps[sid]
        n = num[sid]
        frm = came_from.get(sid)
        frm_html = f'<span class="from">from {", ".join(frm)}</span>' if frm else '<span class="from">start</span>'
        rows = []
        for j, o in enumerate(s["options"]):
            letter = f"{n}{chr(97 + j)}"
            dest = []
            out = o.get("out")
            if out:
                kind = out.get("kind")
                pill = ""
                if kind in PILL:
                    label, bg, fg = PILL[kind]
                    pill = f'<span class="pill" style="background:{bg};color:{fg}">{label}</span>'
                cls = f"out {kind}" if kind in PILL else "out"
                dest.append(
                    f'<div class="{cls}">{pill}<span class="outtext">{esc(out["text"])}</span>'
                    f'{link_html(out, cards, calcs)}{notes_html(out.get("notes", []), cards, calcs)}'
                    f'{orders_html(out.get("orders", []))}</div>'
                )
            if o.get("next"):
                then = "then " if out else ""
                dest.append(f'<div class="goto">{then}→ <b>{num[o["next"]]}</b> · {esc(steps[o["next"]]["h"])}</div>')
            rows.append(
                f'<div class="opt"><div class="letter">{letter}</div>'
                f'<div class="label">{esc(o["label"])}</div><div class="dest">{"".join(dest)}</div></div>'
            )
        hint = f'<div class="hint">{esc(s["hint"])}</div>' if s.get("hint") else ""
        blocks.append(
            f'<section class="kstep"><div class="stephead"><span class="num">{n}</span>'
            f'<span class="h">{esc(s["h"])}</span>{frm_html}</div>'
            f'{notes_html(s.get("notes", []), cards, calcs)}{orders_html(s.get("orders", []))}'
            f'<div class="q">{esc(s["q"])}</div>{hint}{"".join(rows)}</section>'
        )
    return "".join(blocks)


CSS = """
@page { size: A4; margin: 12mm 11mm 12mm 11mm; }
* { box-sizing: border-box; }
html { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
body { margin: 0; font-family: "Avenir Next", Avenir, sans-serif; color: #1A1A1A; font-size: 8.6pt; line-height: 1.32; }
.sheet { page-break-after: always; }
.sheet:last-child { page-break-after: auto; }
table.frame { width: 100%; border-collapse: collapse; }
table.frame > thead > tr > td, table.frame > tbody > tr > td { padding: 0; }
.head { padding-bottom: 5pt; }
.kicker { font-weight: 700; font-size: 7pt; letter-spacing: 1pt; color: #2E5A88; text-transform: uppercase; }
.kicker .badge { background: #8C1C1C; color: #FFFFFF; padding: 0 4pt; border-radius: 2pt; margin-right: 4pt; }
.title { font-weight: 800; font-size: 15pt; letter-spacing: .5pt; color: #1B355E; text-transform: uppercase; margin: 1pt 0; }
.sub { font-style: italic; color: #555555; font-size: 8pt; }
.status { font-style: normal; font-weight: 700; font-size: 6.8pt; letter-spacing: .8pt; text-transform: uppercase; padding: 0 4pt; border-radius: 2pt; margin-left: 4pt; }
.status.draft { background: #FBEFBE; color: #1A1A1A; border: .5pt solid #D97A0B; }
.status.reviewed, .status.approved { background: #CDE7CF; color: #1A1A1A; }
.rule { border-top: 2pt solid #1A1A1A; margin-top: 4pt; }
.rule2 { border-top: .5pt solid #1A1A1A; margin-top: 2pt; }
.kicker2 { margin-top: 5pt; font-weight: 700; font-size: 7pt; letter-spacing: 1pt; color: #2E5A88; text-transform: uppercase; }
.cols { column-count: 2; column-gap: 9pt; }
.kstep { break-inside: avoid; background: #F2F2F2; border-top: 3pt solid #1B355E; border-radius: 4pt; padding: 5pt 6pt 4pt; margin: 0 0 7pt; }
.stephead { display: flex; align-items: baseline; gap: 5pt; }
.num { background: #1B355E; color: #FFFFFF; font-weight: 700; min-width: 13pt; text-align: center; border-radius: 2pt; font-variant-numeric: tabular-nums; }
.h { font-weight: 700; font-size: 9.2pt; flex: 1; }
.from { font-style: italic; color: #555555; font-size: 6.8pt; white-space: nowrap; }
ul.notes { margin: 3pt 0 0; padding: 0; list-style: none; }
ul.notes li { padding-left: 8pt; position: relative; margin-bottom: 1.5pt; }
ul.notes li::before { content: "▪"; position: absolute; left: 0; color: #1B355E; }
ul.notes li.note.crit { background: #F6D2D2; border-left: 2pt solid #B22222; padding: 1pt 3pt 1pt 8pt; }
ul.notes li.note.warn { background: #FBEFBE; border-left: 2pt solid #D97A0B; padding: 1pt 3pt 1pt 8pt; }
ul.notes li.note.info { background: #DCE6F1; border-left: 2pt solid #1B355E; padding: 1pt 3pt 1pt 8pt; }
ul.notes li.note.dontmiss { background: #FBEFBE; border-left: 2pt solid #D97A0B; padding: 1pt 3pt 1pt 8pt; }
ul.notes li.note.crit::before, ul.notes li.note.warn::before, ul.notes li.note.info::before, ul.notes li.note.dontmiss::before { content: ""; }
.ntag { color: #1B355E; }
ul.notes li.note.pearl::before { content: "●"; color: #1B355E; }
ul.notes li.note.pitfall::before { content: "▲"; color: #D97A0B; }
.orders { background: #DCE6F1; border-left: 2pt solid #1B355E; padding: 1pt 3pt 1pt 6pt; margin: 3pt 0 0; }
.orders .otag { font-weight: 700; text-transform: uppercase; color: #1B355E; font-size: 90%; }
.orders ul { margin: 0; padding-left: 10pt; }
.q { font-weight: 700; font-style: italic; color: #1B355E; margin: 4pt 0 2pt; }
.hint { font-style: italic; color: #555555; font-size: 7.4pt; margin-bottom: 2pt; }
.opt { display: grid; grid-template-columns: 15pt 1fr; column-gap: 3pt; border-top: .5pt solid #D4D7DB; padding: 2.5pt 0; }
.letter { font-weight: 700; color: #1B355E; font-variant-numeric: tabular-nums; }
.label { font-weight: 600; }
.dest { grid-column: 2; }
.goto { color: #2E5A88; }
.goto b { font-variant-numeric: tabular-nums; }
.out { margin-top: 1pt; }
.out.picu .outtext, .out.floor .outtext { font-weight: 700; }
.pill { font-weight: 700; font-size: 6.4pt; letter-spacing: .6pt; text-transform: uppercase; padding: 0 3pt; border-radius: 2pt; margin-right: 4pt; }
.xref { display: inline-block; margin-left: 4pt; font-style: italic; color: #2E5A88; font-size: 7.4pt; }
.out ul.notes { margin-top: 1pt; }
.foot { margin-top: 6pt; border-top: .5pt solid #D4D7DB; padding-top: 3pt; font-style: italic; color: #555555; font-size: 6.8pt; }
.legend .pill { margin-right: 2pt; }
"""

LEGEND = "".join(
    f'<span class="pill" style="background:{bg};color:{fg}">{label}</span>'
    for label, bg, fg in PILL.values()
)


def sheet_html(card, keys, guidelines, cards, calcs):
    cat = card.get("cat", "ref")
    names = dict(CATEGORIES)
    num = [c for c, _ in CATEGORIES].index(cat) + 1 if cat in names else 0
    line, checked = source_line(card, guidelines)
    status = card.get("status", "draft")
    sub = esc(line) + (f" · {checked}" if checked else "")
    body = "".join(key_html(k, cards, calcs) for k in keys)
    key_files = ", ".join(f"Content/Keys/{k['id']}.json" for k in keys)
    head = (
        f'<div class="head"><div class="kicker"><span class="badge">{ROMAN[num - 1] if num else ""}</span>'
        f'{esc(names.get(cat, cat))}</div><div class="title">{esc(card["title"])}</div>'
        f'<div class="sub">{sub}<span class="status {status}">{status}</span></div>'
        f'<div class="rule"></div><div class="rule2"></div>'
        f'<div class="kicker2">Algorithm · whole key</div></div>'
    )
    foot = (
        f'<div class="foot legend">Outcome labels: {LEGEND} · Start at 1; at each step pick one answer '
        f'(a, b, …) and follow → to the next step. Print reference generated from {esc(key_files)} — '
        f'the app holds the current version. Not a substitute for clinical judgment.</div>'
    )
    # The thead repeats on every printed page: title, sources, Checked and status on each sheet.
    return (
        f'<div class="sheet"><table class="frame"><thead><tr><td>{head}</td></tr></thead>'
        f'<tbody><tr><td><div class="cols">{body}</div>{foot}</td></tr></tbody></table></div>'
    )


def page(title, sheets):
    return (
        f'<!doctype html><html lang="en"><head><meta charset="utf-8"><title>{esc(title)}</title>'
        f"<style>{CSS}</style></head><body>{''.join(sheets)}</body></html>\n"
    )


def build_pages():
    guidelines = load(CONTENT / "Registry/guidelines.json")
    all_cards = {p.stem: load(p) for p in (CONTENT / "Cards").glob("*.json")}
    card_titles = {cid: c["title"] for cid, c in all_cards.items()}
    calcs = calc_titles()
    pages, sheets = {}, []
    for card, ids in cards_with_keys():
        keys = [load(CONTENT / "Keys" / f"{k}.json") for k in ids]
        sheet = sheet_html(card, keys, guidelines, card_titles, calcs)
        sheets.append(sheet)
        pages[f"keys/{card['id']}"] = page(f"{card['title']} — key", [sheet])
    pages[COMBINED] = page("HepReference — decision keys", sheets)
    return pages


def digest(text):
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def render_pdf(html_text, pdf_path):
    pdf_path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as tmp:
        src = Path(tmp) / "page.html"
        src.write_text(html_text, encoding="utf-8")
        log = Path(tmp) / "chrome.log"
        part = Path(tmp) / "out.pdf"
        cmd = [CHROME, "--headless", "--disable-gpu", "--no-pdf-header-footer", "--no-first-run",
               "--no-default-browser-check", f"--user-data-dir={tmp}/profile",
               f"--print-to-pdf={part}", src.as_uri()]
        # Headless Chrome on macOS writes the PDF, reports "… bytes written to
        # file" and then may never exit — wait for that line, not for the process.
        with open(log, "w") as out:
            # Own process group, so the helpers die with Chrome and free the profile folder.
            proc = subprocess.Popen(cmd, stdout=out, stderr=subprocess.STDOUT, start_new_session=True)
            deadline = time.monotonic() + 120
            done = False
            while time.monotonic() < deadline:
                done = "written to file" in log.read_text(errors="replace")
                if done or proc.poll() is not None:
                    break
                time.sleep(0.25)
            done = done or "written to file" in log.read_text(errors="replace")
            # The line can come before the last bytes land: wait for the PDF trailer.
            while done and time.monotonic() < deadline and not part.read_bytes().rstrip().endswith(b"%%EOF"):
                time.sleep(0.25)
            for sig in (signal.SIGTERM, signal.SIGKILL):
                if proc.poll() is not None:
                    break
                try:
                    os.killpg(proc.pid, sig)
                    proc.wait(timeout=10)
                except (ProcessLookupError, subprocess.TimeoutExpired):
                    pass
        if not done or not part.exists() or part.stat().st_size == 0:
            sys.exit(f"print_keys: Chrome produced no PDF for {pdf_path}\n{log.read_text(errors='replace')[-2000:]}")
        pdf_path.write_bytes(part.read_bytes())


def main(argv):
    pages = build_pages()
    wanted = {name: digest(text) for name, text in pages.items()}
    old = load(MANIFEST) if MANIFEST.exists() else {}

    def stale(name):
        return old.get(name) != wanted[name] or not (OUT / f"{name}.pdf").exists()

    if "--html" in argv:
        i = argv.index("--html")
        if i + 1 >= len(argv):
            sys.exit("usage: python3 tools/print_keys.py --html DIR")
        d = Path(argv[i + 1])
        for name, text in pages.items():
            p = d / f"{name}.html"
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(text, encoding="utf-8")
        print(f"HTML written to {d}")
        return 0

    orphans = sorted(p for p in KEYS_OUT.glob("*.pdf") if f"keys/{p.stem}" not in wanted)
    if "--check" in argv:
        bad = [n for n in wanted if stale(n)] + [str(p.relative_to(ROOT)) for p in orphans]
        if set(old) != set(wanted):
            bad.append("manifest.json lists different pages")
        if bad:
            print("PRINT KEYS STALE — run python3 tools/print_keys.py and commit print/:\n  " + "\n  ".join(bad))
            return 1
        print(f"PRINT KEYS OK ({len(wanted) - 1} keys)")
        return 0

    todo = [n for n in wanted if "--force" in argv or stale(n)]
    if todo and not Path(CHROME).exists():
        print(f"print_keys: Google Chrome not found at {CHROME} (set CHROME) — {len(todo)} PDF(s) not rebuilt")
        return 2
    for n in todo:
        render_pdf(pages[n], OUT / f"{n}.pdf")
        print(f"rendered print/{n}.pdf")
    for p in orphans:
        p.unlink()
        print(f"removed {p.relative_to(ROOT)}")
    KEYS_OUT.mkdir(parents=True, exist_ok=True)
    MANIFEST.write_text(json.dumps(wanted, indent=1, sort_keys=True) + "\n", encoding="utf-8")
    if not todo and not orphans:
        print("PRINT KEYS up to date")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
