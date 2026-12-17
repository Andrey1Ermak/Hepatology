#!/usr/bin/env python3
"""Word review tables of every card (author's request 2026-12-17, D-2026-12-17-3).

The author's own layout: the decision key as one table — each column is the next
step, each row a branch — with ALL text of the card standing in the cell where
it is used. Made for reading, commenting and feedback ("3c, Why: shorten").
Step numbers and answer letters are the same as in print/keys and print/trees.

What goes where:
- steps, answers, outcomes, notes and orders come from the key itself;
- sections that live outside the key (First contact, Don't miss, Pearls, Why,
  Guidelines, Test yourself, lab norms) go to the cell named in
  tools/print_tables_map.json. An item with no valid entry there is never lost:
  it is printed under the table ("Not placed yet") and reported as a warning.
- a branch too deep for six columns continues in the next table.
- cards without a key (reference cards) become a two-column table, block by block.

Built only from the JSON the app ships. Standard library only.

    python3 tools/print_tables.py           # rebuild .docx files whose content changed
    python3 tools/print_tables.py --check   # exit 1 if any .docx is stale or missing (CI)

Output: print/tables/<card_id>.docx.
"""
import io
import re
import sys
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import print_keys as pk   # noqa: E402  numbering, sources, labels
import print_trees as pt  # noqa: E402  runs, colors, styles

ROOT, CONTENT = pk.ROOT, pk.CONTENT
OUT = ROOT / "print/tables"
MAP = ROOT / "tools/print_tables_map.json"
FLAGS = ROOT / "ios/HepReference/HepReference"

WIDTH = 14112            # US Letter landscape, 0.6" margins, in twips
MAXCOLS = 6
NARROW, TALL = 3000, 75  # a step of more than 75 lines in a column under 3000 twips moves to its own table
SZ = pt.SZ
NAVY, BLUE, MAROON, MUTED, INK = pt.NAVY, pt.BLUE, pt.MAROON, pt.MUTED, pt.INK
TAGS = {  # label: (text color, fill)
    "ORDERS": (BLUE, "DCE6F1"), "DON'T MISS": (INK, "FBEFBE"), "PITFALL": (MAROON, "F6D2D2"),
    "PEARL": ("1F5C3A", "DDEFE3"), "WHY": (MUTED, "ECECEC"), "GUIDELINES": (MUTED, "ECECEC"),
    "CASE": (MUTED, "ECECEC"),
}
ORDER = ["orders", "norms", "dontmiss", "pitfall", "pearl", "why", "guidelines", "case"]
FROZEN = {"pathway", "age_switch", "key"}   # drawn as the key, or the hidden rollback of it


# ---------- paragraphs ----------

def plain(text):
    return re.sub(r"\[/?m\]", "", text or "").replace("`", "").replace("**", "")


class Para:
    """One paragraph: XML plus its plain length, for the width estimate."""

    def __init__(self, runs, before=0, after=40, bullet=False, keep=False):
        self.runs, self.before, self.after, self.bullet, self.keep = runs, before, after, bullet, keep
        self.text = "".join(re.findall(r"<w:t [^>]*>([^<]*)</w:t>", "".join(runs)))

    def xml(self, keep=False):
        ppr = "<w:keepNext/>" if self.keep or keep else ""
        if self.bullet:
            ppr += '<w:numPr><w:ilvl w:val="0"/><w:numId w:val="1"/></w:numPr>'
        ppr += f'<w:spacing w:before="{self.before}" w:after="{self.after}" w:line="247" w:lineRule="auto"/>'
        return f'<w:p><w:pPr>{ppr}</w:pPr>{"".join(self.runs)}</w:p>'

    def lines(self, width):
        per = max(6, (width - 180 - (180 if self.bullet else 0)) // 96)
        return -(-max(1, len(self.text)) // per)


class Grid:
    """A small real table inside a cell (lab norms, table blocks)."""
    before, after, bullet, keep = 0, 0, False, False

    def __init__(self, head, rows):
        self.head, self.rows = head, rows
        self.text = " ".join(" ".join(r) for r in [head] + rows)

    def xml(self, keep=False):
        n = len(self.head)

        def row(cells, header):
            tcs = "".join(
                f'<w:tc><w:tcPr><w:tcW w:w="{5000 // n}" w:type="pct"/>'
                + (f'<w:shd w:val="clear" w:color="auto" w:fill="{NAVY}"/>' if header else "")
                + f'</w:tcPr>{Para(md(c, bold=header or i == 0, color="FFFFFF" if header else INK), after=0).xml()}</w:tc>'
                for i, c in enumerate(cells))
            return f"<w:tr><w:trPr><w:cantSplit/></w:trPr>{tcs}</w:tr>"
        cols = "".join('<w:gridCol w:w="1000"/>' for _ in range(n))
        return (f'<w:tbl><w:tblPr><w:tblW w:w="5000" w:type="pct"/>{BORDERS.replace("1A1A1A", "B8BEC4")}</w:tblPr>'
                f'<w:tblGrid>{cols}</w:tblGrid>{row(self.head, True)}{"".join(row(r, False) for r in self.rows)}</w:tbl>'
                '<w:p><w:pPr><w:spacing w:after="0" w:line="120" w:lineRule="exact"/></w:pPr></w:p>')

    def lines(self, width):
        per = max(4, (width - 180) // len(self.head) // 96)
        return sum(max(-(-len(plain(c)) // per) or 1 for c in r) for r in [self.head] + self.rows) + 1


def md(text, **kw):
    kw.setdefault("size", SZ)
    return pt.md_runs(text, **kw)


def tag(name):
    color, fill = TAGS[name]
    return [pt.run(f" {name} ", bold=True, color=color, fill=fill, size=SZ - 4), pt.run(" ")]


class Ctx:
    """Registries shared by all cards."""

    def __init__(self):
        self.guidelines = pk.load(CONTENT / "Registry/guidelines.json")
        self.gl = {g["id"]: (i, g) for i, g in enumerate(self.guidelines)}
        self.cases = {c["id"]: c for c in pk.load(CONTENT / "Registry/cases.json")}
        self.labs = {a["id"]: a for a in pk.load(CONTENT / "Registry/labs.json")}
        self.titles = {p.stem: pk.load(p)["title"] for p in (CONTENT / "Cards").glob("*.json")}
        self.calcs = pk.calc_titles()
        src = "\n".join(p.read_text(encoding="utf-8") for p in sorted(FLAGS.rglob("FeatureFlags.swift")))
        names = {"showsWhy": "Why", "showsGuidelineCompare": "Guidelines", "showsCases": "Case"}
        self.hidden = [n for f, n in names.items() if re.search(rf"\b{f}\b[^\n=]*=\s*false", src)]

    def links(self, o):
        out = []
        if o.get("link_card_id"):
            cid = o["link_card_id"]
            out.append(pt.run(f"  ▸ card: {self.titles.get(cid, cid)}", italic=True, color=BLUE, size=SZ - 2))
        if o.get("link_calc_id"):
            cid = o["link_calc_id"]
            out.append(pt.run(f"  ▸ calculator: {o.get('link_label') or self.calcs.get(cid, cid)}",
                              italic=True, color=BLUE, size=SZ - 2))
        return out

    # One renderer per kind of content; each returns a list of Para/Grid.
    def note(self, n):
        k = n.get("k")
        name = {"dontmiss": "DON'T MISS", "pitfall": "PITFALL", "pearl": "PEARL"}.get(k)
        if name:
            return [Para(tag(name) + md(n["text"]) + self.links(n), before=50)]
        strong = k in ("warn", "crit")
        return [Para(md(n["text"], bold=strong, color=MAROON if strong else INK) + self.links(n),
                     bullet=True, after=20)]

    def orders(self, label, items):
        return [Para(tag("ORDERS") + md(label, bold=True), before=70, after=20, keep=True)] + [
            Para(md(i), bullet=True, after=10) for i in items]

    def why(self, text):
        return [Para(tag("WHY") + md(text), before=70)]

    def compare(self, r):
        out = [Para(tag("GUIDELINES") + md(r["topic"], bold=True)
                    + [pt.run("  " + r["verdict"].upper(), bold=True, color=MAROON, size=SZ - 4)],
                    before=70, after=20, keep=True)]
        # Same order as the app (GuidelineCompareRow): year, then registry order.
        key = lambda g: (self.gl[g][1]["year"], self.gl[g][0], "") if g in self.gl else (9999, 0, g)  # noqa: E731
        for g in sorted(r["positions"], key=key):
            name = pk.short_label(self.gl[g][1]) if g in self.gl else g
            out.append(Para(md(name + ": ", bold=True) + md(r["positions"][g]), bullet=True, after=10))
        if r.get("note"):
            out.append(Para(md(r["note"]), before=20))
        return out

    def case(self, cid):
        c = self.cases[cid]
        return [Para(tag("CASE") + md(c["stem"] + " ") + md(c["question"], bold=True), before=70, after=20),
                Para(md("Answer: ", bold=True) + md(c["answer"]), after=20),
                Para(md("Teaching: ", bold=True) + md(c["teaching"]))]

    def norms(self, analytes):
        ages = {"neo": "0–28 days", "infant": "1–12 months", "child": "1–10 years", "teen": "11–18 years"}
        out, seen = [], []
        for a in analytes:
            t = self.labs[a]
            rows = []
            for b in t["bands"]:
                low, high = b.get("low"), b.get("high")
                lim = (f"{low:g}–{high:g}" if low is not None and high is not None
                       else f"≤ {high:g}" if high is not None else f"≥ {low:g}")
                sex = {"F": "Girls", "M": "Boys"}.get(b.get("sex"), "All")
                rows.append([b.get("label") or ages.get(b["age"], b["age"]), sex, lim])
                if b["source"] in self.gl and b["source"] not in seen:
                    seen.append(b["source"])
            out += [Para(md(f"{t['name']} · {t['unit']}", bold=True, color=BLUE), before=60, after=20, keep=True),
                    Grid(["Age", "Sex", "Range" if any(b.get("low") is not None for b in t["bands"]) else "ULN"], rows)]
            if t.get("note"):
                out.append(Para(md(t["note"])))
        if seen:
            out.append(Para(md("Limits from: " + "; ".join(self.gl[s][1]["citation"] for s in seen),
                               italic=True, color=MUTED, size=SZ - 2)))
        return out


# ---------- items that live outside the key ----------

def outside_items(card, ctx):
    """[(kind, identity, paragraphs)] for every section drawn outside the key."""
    out = []
    for b in card["blocks"]:
        t, h = b["t"], b.get("h")
        if t in FROZEN or (t == "note" and h == "Red flags"):
            continue   # Red flags return only with the old pathways; the key carries their content
        if t == "workup":
            for g in b["groups"]:
                out += [("orders", f"{g['label']} · {i}", (g["label"], i)) for i in g["items"]]
        elif t == "list" and h == "Don't miss":
            for i in b["items"]:
                text = i if isinstance(i, str) else i["t"] + ": " + "; ".join(i["sub"])
                out.append(("dontmiss", text, ctx.note({"k": "dontmiss", "text": text})))
        elif t == "pearls":
            out += [(i["k"], i["text"], ctx.note(i)) for i in b["items"]]
        elif t == "text" and h == "Why":
            out += [("why", p, ctx.why(p)) for p in b["text"].split("\n\n")]
        elif t == "guideline_compare":
            out += [("guidelines", r["topic"], ctx.compare(r)) for r in b["rows"]]
        elif t == "case":
            out += [("case", c, ctx.case(c)) for c in b["case_ids"]]
        elif t == "lab_norms":
            out.append(("norms", h, ctx.norms(b["analytes"])))
        else:
            out.append(("other", h or t, [Para(md(h or t, bold=True, color=BLUE), keep=True)] + block(b, ctx)))
    return out


def place(card, key, ctx, rules):
    """Match items to cells. Returns {(step, option|None, spot): [item…]}, [unplaced item…], [warning…]."""
    steps = {s["id"]: s for s in key["steps"]}
    cells, loose, warn, used = {}, [], [], set()
    for kind, ident, body in outside_items(card, ctx):
        n = next((n for n, r in enumerate(rules) if r["kind"] == kind and ident.startswith(r["starts"])), None)
        where = None
        if n is not None:
            used.add(n)
            r = rules[n]
            s = steps.get(r["step"])
            if s and not r.get("answer"):
                where = (r["step"], None, "step")
            elif s:
                j = next((j for j, o in enumerate(s["options"]) if o["label"].startswith(r["answer"])), None)
                where = None if j is None else (r["step"], j, r.get("cell", "outcome"))
        if where:
            cells.setdefault(where, []).append((kind, body))
        else:
            loose.append((kind, body))
            warn.append(f"{card['id']}: not placed — {kind}: {ident[:70]}")
    warn += [f"{card['id']}: map entry matches nothing — {r['kind']}: {r['starts'][:60]}"
             for n, r in enumerate(rules) if n not in used]
    return cells, loose, warn


def flow(items, ctx):
    """Paragraphs of placed items in reading order; First contact items regrouped under their label."""
    out = []
    for kind in ORDER + ["other"]:
        mine = [b for k, b in items if k == kind]
        if kind == "orders":
            groups = {}
            for label, item in mine:
                groups.setdefault(label, []).append(item)
            for label, its in groups.items():
                out += ctx.orders(label, its)
        else:
            for b in mine:
                out += b
    return out


# ---------- key → tables ----------

class Cell:
    def __init__(self, paras, col, span=1, rows=1, fill=None, step=None):
        self.paras, self.col, self.span, self.rows, self.fill = paras, col, span, rows, fill
        self.step = step   # the step whose text stands in this merged cell


class KeyTables:
    def __init__(self, key, ctx, cells):
        self.key, self.ctx, self.cells = key, ctx, cells
        tree = pt.Tree(key, ctx.titles, ctx.calcs)
        self.steps, self.order, self.num, self.home = tree.steps, tree.order, tree.num, tree.home
        self.broken, self.need = set(), {}
        self.measure(key["start"], set())
        # A long step squeezed into a narrow column is hard to read: give it its own table, with a wide top row.
        while (sid := self.squeezed()):
            self.broken.add(sid)
            self.need = {}
            self.measure(key["start"], set())

    def child(self, sid, j):
        """The next step drawn under this answer, if this is its home."""
        n = self.steps[sid]["options"][j].get("next")
        return n if n in self.steps and self.home.get(n) == (sid, j) else None

    def measure(self, sid, seen):
        """Columns a step needs; a child that would not fit in MAXCOLS starts its own table."""
        seen.add(sid)
        need = 2
        for j, o in enumerate(self.steps[sid]["options"]):
            n = self.child(sid, j)
            if n is None or n in seen:
                continue
            cost = (2 if o.get("out") else 1) + self.measure(n, seen)
            if cost > MAXCOLS:
                self.broken.add(n)
            elif n not in self.broken:
                need = max(need, cost)
        self.need[sid] = need
        return need

    def name(self, sid, j):
        return f"{self.num[sid]}{chr(97 + j)}"

    def placed(self, *where):
        return flow(self.cells.get(where, []), self.ctx)

    def heading(self, sid):
        return [Para([pt.run(f"{self.num[sid]}  {self.steps[sid]['h']}", bold=True, color=BLUE, size=SZ + 1)],
                     before=50, keep=True)]

    def info(self, sid):
        s, c = self.steps[sid], self.ctx
        notes = sum((c.note(n) for n in s.get("notes", [])), [])
        orders = sum((c.orders(g["label"], g["items"]) for g in s.get("orders", [])), [])
        return notes, orders + self.placed(sid, None, "step")

    def ask(self, sid):
        s = self.steps[sid]
        return [Para(md(s["q"] + " ", bold=True) + md(s.get("hint", ""), italic=True, color=MUTED), before=50)]

    def step_body(self, sid):
        notes, rest = self.info(sid)
        return self.heading(sid) + notes + rest + self.ask(sid)

    def outcome(self, sid, j, go):
        o, c = self.steps[sid]["options"][j], self.ctx
        out, paras = o.get("out"), []
        if out:
            kind = out.get("kind")
            paras.append(Para(([pt.pill(kind), pt.run("  ")] if kind in pt.PILLS else [])
                              + md(out["text"], bold=True) + c.links(out)))
        if go:
            n = o["next"]
            below = " — next table" if self.child(sid, j) == n else ""
            paras.append(Para(md(f"{'Then → ' if out else '→ '}{self.num[n]}  {self.steps[n]['h']}{below}",
                                 italic=True, color=MUTED)))
        if out:
            for n in out.get("notes", []):
                paras += c.note(n)
            for g in out.get("orders", []):
                paras += c.orders(g["label"], g["items"])
        return paras + self.placed(sid, j, "outcome")

    def rows(self, sid, col, last):
        """Rows of a step whose answers start in column `col`; `last` is the table's column count."""
        out = []
        for j, o in enumerate(self.steps[sid]["options"]):
            n = self.child(sid, j)
            inline = n if n and n not in self.broken else None
            cond = [Para([pt.run(self.name(sid, j) + "  ", bold=True, color=BLUE, size=SZ)]
                         + md(o["label"], bold=True), after=50)] + self.placed(sid, j, "answer")
            if not inline:
                body = self.outcome(sid, j, bool(o.get("next")))
                out.append([Cell(cond, col), Cell(body, col + 1, last - col - 1)])
                continue
            if o.get("out"):
                sub = self.rows(inline, col + 2, last)
                head = [Cell(cond, col, rows=len(sub)),
                        Cell(self.outcome(sid, j, False) + self.step_body(inline), col + 1,
                             rows=len(sub), step=inline)]
            else:
                sub = self.rows(inline, col + 1, last)
                head = [Cell(cond + self.placed(sid, j, "outcome") + self.step_body(inline), col,
                             rows=len(sub), step=inline)]
            sub[0] = head + sub[0]
            out += sub
        return out

    def table(self, root):
        n = self.need[root]
        notes, rest = self.info(root)
        left = self.heading(root) + notes + self.ask(root)
        came = [self.name(s, j) for s in self.order for j, o in enumerate(self.steps[s]["options"])
                if o.get("next") == root]
        if came:
            left[0] = Para(left[0].runs + [pt.run("   from " + ", ".join(came), italic=True, color=MUTED, size=SZ - 2)],
                           before=0, keep=True)
        fill = "F4F6F9"
        if rest and n > 1:
            # Two halves: what to look at and ask · what to order and know.
            a = n // 2
            band = [Cell(left, 0, a, fill=fill), Cell(rest, a, n - a, fill=fill)]
        else:
            band = [Cell(left + rest, 0, n, fill=fill)]
        return n, [band] + self.rows(root, 0, n)

    def squeezed(self):
        worst = (TALL, "")
        for n, rows in self.build():
            w = widths(n, rows)
            for r in rows:
                for c in r:
                    if c.step and w[c.col] < NARROW:
                        worst = max(worst, (sum(p.lines(w[c.col]) for p in c.paras), c.step))
        return worst[1] or None

    def build(self):
        return [self.table(s) for s in self.order if s == self.key["start"] or s in self.broken]


# ---------- layout ----------

def heights(rows, w):
    """Estimated row heights in lines; a merged cell that is too tall stretches its last row, as Word does."""
    h = [max([1] + [sum(p.lines(sum(w[c.col:c.col + c.span])) for p in c.paras) for c in r if c.rows == 1])
         for r in rows]
    for span in sorted({c.rows for r in rows for c in r if c.rows > 1}):
        for i, r in enumerate(rows):
            for c in r:
                if c.rows == span:
                    need = sum(p.lines(sum(w[c.col:c.col + c.span])) for p in c.paras)
                    short = need - sum(h[i:i + span])
                    if short > 0:
                        h[i + span - 1] += short
    return h


def widths(n, rows):
    """Column widths that make the table shortest; whole numbers only, so every machine agrees."""
    low = [1350] * n
    for r in rows:
        for c in r:
            if c.span == 1:
                word = max((len(x) for p in c.paras if isinstance(p, Para) for x in re.split(r"[\s/–—-]+", p.text)),
                           default=0)
                low[c.col] = max(low[c.col], min(2200, word * 112 + 200))
    if sum(low) > WIDTH:
        low = [x * WIDTH // sum(low) for x in low]
    w = [WIDTH // n] * n
    w[-1] += WIDTH - sum(w)
    for i in range(n):   # respect the minimum first
        while w[i] < low[i]:
            j = max(range(n), key=lambda k: w[k] - low[k])
            take = min(low[i] - w[i], max(1, w[j] - low[j]))
            w[i] += take
            w[j] -= take
    best = sum(heights(rows, w))
    for move in (1600, 800, 400, 200):
        better = True
        while better:
            better = False
            for i in range(n):
                for j in range(n):
                    if i != j and w[j] - move >= low[j]:
                        v = list(w)
                        v[i] += move
                        v[j] -= move
                        t = sum(heights(rows, v))
                        if t < best:
                            w, best, better = v, t, True
    return w


BORDERS = "<w:tblBorders>" + "".join(
    f'<w:{s} w:val="single" w:sz="4" w:space="0" w:color="1A1A1A"/>'
    for s in ("top", "left", "bottom", "right", "insideH", "insideV")) + "</w:tblBorders>"
MARGINS = ('<w:tblCellMar><w:top w:w="50" w:type="dxa"/><w:left w:w="90" w:type="dxa"/>'
           '<w:bottom w:w="50" w:type="dxa"/><w:right w:w="90" w:type="dxa"/></w:tblCellMar>')


def table_xml(n, rows, w=None, band=True):
    w = w or widths(n, rows)
    h = heights(rows, w)
    open_ = {}   # column -> (cell, rows left) for merged cells running down
    xml = []
    for i, r in enumerate(rows):
        here = {c.col: c for c in r}
        tcs, col = [], 0
        while col < n:
            if col in here:
                c = here[col]
                merge = '<w:vMerge w:val="restart"/>' if c.rows > 1 else ""
                paras = "".join(p.xml(keep=band and i == 0) for p in c.paras) or "<w:p/>"
                if c.rows > 1:
                    open_[col] = [c, c.rows - 1]
            else:
                c, left = open_[col]
                merge, paras = "<w:vMerge/>", "<w:p/>"
                open_[col][1] = left - 1
            tcs.append(f'<w:tc><w:tcPr><w:tcW w:w="{sum(w[col:col + c.span])}" w:type="dxa"/>'
                       + (f'<w:gridSpan w:val="{c.span}"/>' if c.span > 1 else "") + merge
                       + (f'<w:shd w:val="clear" w:color="auto" w:fill="{c.fill}"/>' if c.fill else "")
                       + f"</w:tcPr>{paras}</w:tc>")
            col += c.span
        whole = "<w:trPr><w:cantSplit/></w:trPr>" if h[i] <= 24 else ""
        xml.append(f"<w:tr>{whole}{''.join(tcs)}</w:tr>")
    grid = "".join(f'<w:gridCol w:w="{x}"/>' for x in w)
    return (f'<w:tbl><w:tblPr><w:tblW w:w="{WIDTH}" w:type="dxa"/>{BORDERS}<w:tblLayout w:type="fixed"/>{MARGINS}</w:tblPr>'
            f"<w:tblGrid>{grid}</w:tblGrid>{''.join(xml)}</w:tbl>")


# ---------- blocks of cards without a key ----------

def block(b, ctx):
    t = b["t"]
    if t == "note":
        strong = b.get("k") in ("crit", "warn")
        return [Para(md(x, color=MAROON if strong else INK)) for x in b["text"].split("\n") if x]
    if t == "text":
        return [Para(md(x), after=80) for x in b["text"].split("\n") if x]
    if t == "list":
        out = []
        for i in b["items"]:
            if isinstance(i, str):
                out.append(Para(md(i), bullet=True, after=20))
            else:
                out.append(Para(md(i["t"], bold=True), before=40, after=10, keep=True))
                out += [Para(md(x), bullet=True, after=10) for x in i["sub"]]
        return out
    if t == "kv":
        return [Para(md(r[0] + ": ", bold=True) + md(r[1]), bullet=True, after=20) for r in b["rows"]]
    if t == "table":
        return [Grid(b["head"], b["rows"])]
    if t == "workup":
        return sum((ctx.orders(g["label"], g["items"]) for g in b["groups"]), [])
    if t == "lab_norms":
        return ctx.norms(b["analytes"])
    if t == "pearls":
        return sum((ctx.note(i) for i in b["items"]), [])
    if t == "guideline_compare":
        return sum((ctx.compare(r) for r in b["rows"]), [])
    if t == "case":
        return sum((ctx.case(c) for c in b["case_ids"]), [])
    if t in ("numeric_calc", "score_calc", "chip_screen"):
        name = b.get("label") or ctx.calcs.get(b["calc_id"], b["calc_id"])
        return [Para([pt.run(f"▸ calculator: {name}", italic=True, color=BLUE, size=SZ)])]
    sys.exit(f"print_tables: block type '{t}' has no renderer — add one in block()")


# ---------- one card ----------

def strings(x):
    """Every text the reader should find: all string values except ids and codes."""
    skip = {"t", "k", "id", "key_id", "path_id", "calc_id", "link_card_id", "link_calc_id", "next", "kind", "age",
            "verdict", "analytes", "case_ids", "start", "link_label", "source", "sex"}
    if isinstance(x, str):
        yield x
    elif isinstance(x, list):
        for y in x:
            yield from strings(y)
    elif isinstance(x, dict):
        for a, y in x.items():
            # {"t": title, "sub": […]} is a list item, where "t" is text, not a type.
            if a not in skip or (a == "t" and "sub" in x):
                yield from strings(y)


def sheet(card, ctx, rules):
    ids = [b["key_id"] for b in card["blocks"] if b["t"] == "key"]
    cat, names = card.get("cat", "ref"), dict(pk.CATEGORIES)
    line, checked = pk.source_line(card, ctx.guidelines)
    status = card.get("status", "draft")
    legend = sum((tag(t) for t in TAGS), [])
    intro = ("mark the section a text comes from. Labels 1a, 2b… match print/keys and print/trees; use them in feedback."
             if ids else "mark the section a text comes from.")
    if ctx.hidden and ids:
        intro += f" Hidden in the app for now: {', '.join(ctx.hidden)}."
    body = [
        Para([pt.run(names.get(cat, cat).upper() + f" · {card['id']}", bold=True, color=BLUE, size=14)], after=0, keep=True),
        Para([pt.run(card["title"], bold=True, color=NAVY, size=32)], after=10, keep=True),
        Para([pt.run(line + (f" · {checked}" if checked else "") + "  ", italic=True, color=MUTED, size=16),
              pt.run(f" {status.upper()} ", bold=True, color=INK, size=13,
                     fill="CDE7CF" if status in ("reviewed", "approved") else "FBEFBE")], after=30, keep=True),
        Para(legend + [pt.run(intro, color=MUTED, size=15)], after=100, keep=True),
    ]
    xml, warn = [p.xml() for p in body], []
    need = []
    if ids:
        key = pk.load(CONTENT / "Keys" / f"{ids[0]}.json")
        cells, loose, warn = place(card, key, ctx, rules)
        made = KeyTables(key, ctx, cells)
        for i, (n, rows) in enumerate(made.build()):
            if i:
                xml.append('<w:p><w:pPr><w:spacing w:before="0" w:after="120"/></w:pPr></w:p>')
            xml.append(table_xml(n, rows))
        if loose:
            xml.append(Para(md("Not placed yet", bold=True, color=MAROON)
                            + md("  — add a line to tools/print_tables_map.json", italic=True, color=MUTED),
                            before=160, keep=True).xml())
            xml += [p.xml() for p in flow(loose, ctx)]
        need += list(strings(key["steps"]))
        shown = [b for b in card["blocks"] if b["t"] not in FROZEN and not (b["t"] == "note" and b.get("h") == "Red flags")]
        need += [x for b in shown for x in strings({a: v for a, v in b.items() if a != "h"})]
    else:
        rows = []
        for b in card["blocks"]:
            h = b.get("h") or {"pearls": "Pearls & pitfalls", "numeric_calc": "Calculator"}.get(b["t"], "")
            rows.append([Cell([Para(md(h, bold=True, color=BLUE))], 0), Cell(block(b, ctx), 1)])
        xml.append(table_xml(2, rows, [2700, WIDTH - 2700], band=False))
        shown = card["blocks"]
        need += list(strings(shown))
    need += [x for b in shown if b["t"] == "case" for c in b["case_ids"]
             for x in (ctx.cases[c][f] for f in ("stem", "question", "answer", "teaching"))]
    srcs = [ctx.gl[g][1] for g in card.get("guidelines", []) if g in ctx.gl]
    if srcs:
        xml.append(Para(md("Sources: ", bold=True) + [
            pt.run(f"{pk.short_label(g)} — {g['citation']} (checked {g.get('checked', '—')}). ", size=SZ - 3)
            for g in srcs], before=120).xml())
    if card.get("related"):
        xml.append(Para(md("Related cards: ", bold=True)
                        + md(" · ".join(ctx.titles.get(r, r) for r in card["related"]))).xml())
    files = f"Content/Cards/{card['id']}.json" + (f" and Content/Keys/{ids[0]}.json" if ids else "")
    xml.append(Para([pt.run(f"Generated from {files} by tools/print_tables.py — edits here are overwritten; "
                            "send feedback instead. Not a substitute for clinical judgment.",
                            italic=True, color=MUTED, size=13)], before=80).xml())
    xml = "".join(xml)
    # Nothing may be lost: every string of the card and its key has to be in the document.
    text = "\n".join("".join(re.findall(r"<w:t [^>]*>([^<]*)</w:t>", p)) for p in xml.split("</w:p>"))
    for x in need:
        for part in re.split(r"\n+", x):
            if pt.escape(plain(part)) not in text:
                sys.exit(f"print_tables: {card['id']}: text lost: {part[:120]}")
    return xml, warn


# ---------- package ----------

NUMBERING = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
             '<w:numbering xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
             '<w:abstractNum w:abstractNumId="0"><w:multiLevelType w:val="hybridMultilevel"/><w:lvl w:ilvl="0">'
             '<w:start w:val="1"/><w:numFmt w:val="bullet"/><w:lvlText w:val="•"/><w:lvlJc w:val="left"/>'
             '<w:pPr><w:ind w:left="180" w:hanging="180"/></w:pPr></w:lvl></w:abstractNum>'
             '<w:num w:numId="1"><w:abstractNumId w:val="0"/></w:num></w:numbering>')


def parts(title, body):
    doc = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
           '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>' + body
           + '<w:sectPr><w:pgSz w:w="15840" w:h="12240" w:orient="landscape"/><w:pgMar w:top="864" w:right="864" '
           'w:bottom="864" w:left="864" w:header="432" w:footer="432" w:gutter="0"/></w:sectPr></w:body></w:document>')
    ct = pt.CT.replace("</Types>", '<Override PartName="/word/numbering.xml" ContentType="application/vnd.openxmlformats'
                       '-officedocument.wordprocessingml.numbering+xml"/></Types>')
    rels = pt.DOC_RELS.replace("</Relationships>", '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/'
                               'officeDocument/2006/relationships/numbering" Target="numbering.xml"/></Relationships>')
    return {"[Content_Types].xml": ct, "_rels/.rels": pt.RELS, "word/document.xml": doc,
            "word/_rels/document.xml.rels": rels, "word/styles.xml": pt.STYLES, "word/numbering.xml": NUMBERING,
            "docProps/core.xml": pt.core(title)}


def write(path, files):
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as z:
        for name, data in files.items():
            info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            z.writestr(info, data)
    path.write_bytes(buf.getvalue())


def same(path, files):
    """Compare what is inside, not the zip bytes: compression may differ between machines."""
    if not path.exists():
        return False
    try:
        with zipfile.ZipFile(path) as z:
            return {n: z.read(n).decode("utf-8") for n in z.namelist()} == files
    except (zipfile.BadZipFile, UnicodeDecodeError):
        return False


def build():
    ctx, rules = Ctx(), pk.load(MAP)
    files, warn = {}, []
    ids = [e["id"] for e in pk.load(CONTENT / "manifest.json")]
    for cid in ids:
        card = pk.load(CONTENT / "Cards" / f"{cid}.json")
        body, w = sheet(card, ctx, rules.get(cid, []))
        files[OUT / f"{cid}.docx"] = parts(f"{card['title']} — review table", body)
        warn += w
    return files, warn


def main(argv):
    files, warn = build()
    stale = [p for p, f in files.items() if not same(p, f)]
    orphans = sorted(p for p in OUT.glob("*.docx") if p not in files and not p.name.startswith("~$"))
    for w in warn:
        print(f"warning: print_tables: {w}")
    if "--check" in argv:
        bad = [str(p.relative_to(ROOT)) for p in stale + orphans]
        if bad:
            print("PRINT TABLES STALE — run python3 tools/print_tables.py and commit print/:\n  " + "\n  ".join(bad))
            return 1
        print(f"PRINT TABLES OK ({len(files)} cards)")
        return 0
    OUT.mkdir(parents=True, exist_ok=True)
    for p in stale:
        write(p, files[p])
        print(f"wrote {p.relative_to(ROOT)}")
    for p in orphans:
        p.unlink()
        print(f"removed {p.relative_to(ROOT)}")
    if not stale and not orphans:
        print("PRINT TABLES up to date")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
