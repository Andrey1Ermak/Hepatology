#!/usr/bin/env python3
"""Word decision trees of every decision key (author's request 2026-12-10, D-2026-12-10-3).

print_keys.py lays each key out as numbered boxes (PDF). This tool draws the
same key as one plain-text tree in Word — trunk and branches with ├── │ └──,
like the author's hand sketch — so it can be read top to bottom, annotated and
edited in Word. Step numbers and answer letters (1a, 2c…) are the same as in
the PDF, so both print views point at each other.

Built only from the JSON the app ships (via print_keys.py helpers), never drawn
by hand. Standard library only: the .docx is written as raw WordprocessingML,
byte-for-byte reproducible, so the check needs no Word and no Chrome.

    python3 tools/print_trees.py           # rebuild .docx files whose content changed
    python3 tools/print_trees.py --check   # exit 1 if any .docx is stale or missing (CI)

Output: print/trees/<card_id>.docx and print/HepReference-trees.docx.
"""
import sys
import zipfile
from io import BytesIO
from pathlib import Path
from xml.sax.saxutils import escape

sys.path.insert(0, str(Path(__file__).resolve().parent))
import print_keys as pk  # noqa: E402  (same folder; shares numbering, sources, labels)

ROOT = pk.ROOT
CONTENT = pk.CONTENT
OUT = ROOT / "print"
TREES = OUT / "trees"
COMBINED = OUT / "HepReference-trees.docx"

SANS = "Avenir Next"   # §12.1
MONO = "Menlo"         # tree connectors only: fixed width keeps the trunk lines straight
SZ = 19                # half-points: 9.5 pt body
MONO_TWIPS = 1233 / 2048 * SZ / 2 * 20   # Menlo advance width at SZ, in twips

NAVY, BLUE, MAROON, MUTED, INK, RULE = "1B355E", "2E5A88", "8C1C1C", "555555", "1A1A1A", "8A939B"
NOTE_FILL = {"crit": "F6D2D2", "warn": "FBEFBE", "info": "DCE6F1", "dontmiss": "FBEFBE"}
NOTE_TAG = {"dontmiss": "Don't miss: ", "pearl": "Pearl: ", "pitfall": "Pitfall: "}
PILLS = {k: (label.upper(), bg.lstrip("#"), fg.lstrip("#")) for k, (label, bg, fg) in pk.PILL.items()}


# ---------- WordprocessingML ----------

def run(text, bold=False, italic=False, color=None, fill=None, size=SZ, font=SANS, caps=False):
    rpr = [f'<w:rFonts w:ascii="{font}" w:hAnsi="{font}" w:cs="{font}"/>']
    if bold:
        rpr.append("<w:b/>")
    if italic:
        rpr.append("<w:i/>")
    if caps:
        rpr.append("<w:caps/>")
    if color:
        rpr.append(f'<w:color w:val="{color}"/>')
    rpr.append(f'<w:sz w:val="{size}"/><w:szCs w:val="{size}"/>')
    if fill:
        rpr.append(f'<w:shd w:val="clear" w:color="auto" w:fill="{fill}"/>')
    return f'<w:r><w:rPr>{"".join(rpr)}</w:rPr><w:t xml:space="preserve">{escape(text)}</w:t></w:r>'


def para(runs, before=0, after=0, indent_chars=0, border=None, keep_next=False, page_break=False):
    ppr = []
    if keep_next:
        ppr.append("<w:keepNext/>")
    if page_break:
        ppr.append("<w:pageBreakBefore/>")
    if border:
        ppr.append(border)
    ppr.append(f'<w:spacing w:before="{before}" w:after="{after}" w:line="252" w:lineRule="auto"/>')
    if indent_chars:
        tw = round(indent_chars * MONO_TWIPS)
        ppr.append(f'<w:ind w:left="{tw}" w:hanging="{tw}"/>')
    return f'<w:p><w:pPr>{"".join(ppr)}</w:pPr>{"".join(runs)}</w:p>'


def md_runs(text, **kw):
    """Card text keeps **bold** (CardMarkup.swift); drop the phone markup and backticks."""
    import re
    text = re.sub(r"\[/?m\]", "", text or "").replace("`", "")
    out = []
    for i, part in enumerate(re.split(r"\*\*(.+?)\*\*", text)):
        if part:
            out.append(run(part, **{**kw, "bold": kw.get("bold") or i % 2 == 1}))
    return out


def pill(kind):
    label, bg, fg = PILLS[kind]
    return run(f" {label} ", bold=True, color=fg, fill=bg, size=SZ - 4)


# ---------- tree ----------

class Tree:
    def __init__(self, key, card_titles, calcs):
        self.key = key
        self.steps = {s["id"]: s for s in key["steps"]}
        self.order, self.num = pk.numbering(key)
        self.cards, self.calcs = card_titles, calcs
        self.done = set()
        self.lines = []
        # Where each step is drawn: under the first answer that leads to it without an outcome of
        # its own (the main "well" branch), else under the first answer that leads to it.
        came = {}
        for sid in self.order:
            for j, o in enumerate(self.steps[sid]["options"]):
                if o.get("next"):
                    came.setdefault(o["next"], []).append((sid, j))
        self.home = {n: next((pj for pj in c if not self.steps[pj[0]]["options"][pj[1]].get("out")), c[0])
                     for n, c in came.items()}

    def line(self, prefix, runs, before=0, keep_next=False):
        lead = [run(prefix, font=MONO, color=RULE)] if prefix else []
        self.lines.append(para(lead + runs, before=before, indent_chars=len(prefix), keep_next=keep_next))

    def links(self, obj):
        out = []
        if obj.get("link_card_id"):
            cid = obj["link_card_id"]
            out.append(run(f"  ▸ card: {self.cards.get(cid, cid)}", italic=True, color=BLUE, size=SZ - 2))
        if obj.get("link_calc_id"):
            cid = obj["link_calc_id"]
            out.append(run(f"  ▸ calculator: {obj.get('link_label') or self.calcs.get(cid, cid)}",
                           italic=True, color=BLUE, size=SZ - 2))
        return out

    def notes(self, prefix, notes):
        for n in notes:
            fill = NOTE_FILL.get(n.get("k"))
            tag = NOTE_TAG.get(n.get("k"))
            runs = [run(tag, bold=True, color=NAVY, fill=fill, size=SZ - 1)] if tag else []
            self.line(prefix, runs + md_runs(n["text"], italic=not fill, color=INK if fill else MUTED,
                                             fill=fill, size=SZ - 1) + self.links(n))

    def orders(self, prefix, groups):
        """Orders of a step or outcome (F-2026-12-12-1): one line per group."""
        for g in groups:
            fill = NOTE_FILL["info"]
            self.line(prefix, [run("Orders · ", bold=True, color=NAVY, fill=fill, size=SZ - 1)]
                      + md_runs(g["label"] + ": ", bold=True, fill=fill, size=SZ - 1)
                      + md_runs("; ".join(g["items"]), fill=fill, size=SZ - 1))

    def outcome(self, out):
        runs = [run("  →  ", color=RULE)]
        if out.get("kind") in PILLS:
            runs += [pill(out["kind"]), run("  ")]
        strong = out.get("kind") in ("picu", "floor")
        return runs + md_runs(out["text"], bold=strong) + self.links(out)

    def step(self, sid, p):
        s = self.steps[sid]
        n = self.num[sid]
        self.done.add(sid)
        self.line(p, [run(f" {n} ", bold=True, color="FFFFFF", fill=NAVY), run("  "),
                      run(s["h"], bold=True, size=SZ + 3, color=NAVY)], before=80, keep_next=True)
        stem = p + "│   "
        self.notes(stem, s.get("notes", []))
        self.orders(stem, s.get("orders", []))
        self.line(stem, [run(s["q"], bold=True, italic=True, color=NAVY)], keep_next=True)
        if s.get("hint"):
            self.line(stem, [run(s["hint"], italic=True, color=MUTED, size=SZ - 1)])
        opts = s["options"]
        for j, o in enumerate(opts):
            last = j == len(opts) - 1
            branch = p + ("└── " if last else "├── ")
            cont = p + ("    " if last else "│   ")
            letter = run(f"{n}{chr(97 + j)}  ", bold=True, color=NAVY, size=SZ - 1)
            nxt = o.get("next")
            runs = [letter] + md_runs(o["label"], bold=bool(nxt))
            if o.get("out"):
                runs += self.outcome(o["out"])
            self.line(branch, runs)
            if o.get("out"):
                self.notes(cont + "    ", o["out"].get("notes", []))
                self.orders(cont + "    ", o["out"].get("orders", []))
            if nxt and nxt in self.steps:
                if nxt in self.done or self.home.get(nxt) != (sid, j):
                    self.line(cont, [run("→ go to ", color=BLUE), run(f" {self.num[nxt]} ", bold=True,
                              color="FFFFFF", fill=NAVY), run(f"  {self.steps[nxt]['h']}", color=BLUE)])
                else:
                    self.line(cont + "│", [])
                    self.step(nxt, cont)
            if not last and (nxt or o.get("out", {}).get("notes") or o.get("out", {}).get("orders")):
                self.line(p + "│", [])

    def build(self):
        self.step(self.key["start"], "")
        # Steps not reachable from the start would be lost silently; the app would not show them either.
        missing = [sid for sid in self.order if sid not in self.done]
        if missing:
            sys.exit(f"print_trees: {self.key['id']}: steps not drawn: {missing}")
        return self.lines


def sheet(card, keys, guidelines, card_titles, calcs, first):
    cat = card.get("cat", "ref")
    names = dict(pk.CATEGORIES)
    num = [c for c, _ in pk.CATEGORIES].index(cat) + 1 if cat in names else 0
    line, checked = pk.source_line(card, guidelines)
    status = card.get("status", "draft")
    status_fill = "CDE7CF" if status in ("reviewed", "approved") else "FBEFBE"
    out = [
        para([run(f" {pk.ROMAN[num - 1] if num else ''} ", bold=True, color="FFFFFF", fill=MAROON, size=14),
              run("  " + names.get(cat, cat), bold=True, color=BLUE, size=14, caps=True)],
             page_break=not first, keep_next=True),
        para([run(card["title"], bold=True, color=NAVY, size=32, caps=True)], before=20, keep_next=True),
        para([run(line + (f" · {checked}" if checked else ""), italic=True, color=MUTED, size=16),
              run("  "), run(f" {status.upper()} ", bold=True, color=INK, fill=status_fill, size=13)],
             keep_next=True,
             border=f'<w:pBdr><w:bottom w:val="double" w:sz="6" w:space="4" w:color="{INK}"/></w:pBdr>'),
        para([run("Algorithm · decision tree", bold=True, color=BLUE, size=14, caps=True)], before=120, after=60),
    ]
    for k in keys:
        out += Tree(k, card_titles, calcs).build()
    legend = []
    for kind in ("picu", "floor", "step", "dc"):
        legend += [pill(kind), run(" ")]
    key_files = ", ".join(f"Content/Keys/{k['id']}.json" for k in keys)
    out.append(para(legend + [run(
        f"  Start at 1; at each step take one branch. Numbers and letters match the PDF key "
        f"(print/keys). Generated from {key_files} — the app holds the current version. "
        f"Not a substitute for clinical judgment.", italic=True, color=MUTED, size=13)],
        before=200, border=f'<w:pBdr><w:top w:val="single" w:sz="4" w:space="4" w:color="D4D7DB"/></w:pBdr>'))
    return out


# ---------- package ----------

CT = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
      '<Default Extension="xml" ContentType="application/xml"/>'
      '<Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>'
      '<Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/>'
      '<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
      '</Types>')
RELS = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
        '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>'
        '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
        '</Relationships>')
DOC_RELS = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
            '</Relationships>')
STYLES = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
          '<w:styles xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
          f'<w:docDefaults><w:rPrDefault><w:rPr><w:rFonts w:ascii="{SANS}" w:hAnsi="{SANS}" w:cs="{SANS}"/>'
          f'<w:color w:val="{INK}"/><w:sz w:val="{SZ}"/><w:szCs w:val="{SZ}"/><w:lang w:val="en-US"/></w:rPr></w:rPrDefault>'
          '<w:pPrDefault><w:pPr><w:spacing w:after="0" w:line="252" w:lineRule="auto"/></w:pPr></w:pPrDefault></w:docDefaults>'
          '<w:style w:type="paragraph" w:default="1" w:styleId="Normal"><w:name w:val="Normal"/></w:style>'
          '</w:styles>')


def core(title):
    return ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            '<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
            'xmlns:dc="http://purl.org/dc/elements/1.1/">'
            f'<dc:title>{escape(title)}</dc:title><dc:creator>HepReference</dc:creator></cp:coreProperties>')


def docx(title, body):
    document = (
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>'
        + "".join(body)
        # US Letter, 0.6" margins.
        + '<w:sectPr><w:pgSz w:w="12240" w:h="15840"/>'
        '<w:pgMar w:top="864" w:right="864" w:bottom="864" w:left="864" w:header="432" w:footer="432" w:gutter="0"/>'
        '</w:sectPr></w:body></w:document>'
    )
    buf = BytesIO()
    with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as z:
        for name, data in [("[Content_Types].xml", CT), ("_rels/.rels", RELS),
                           ("word/document.xml", document), ("word/_rels/document.xml.rels", DOC_RELS),
                           ("word/styles.xml", STYLES), ("docProps/core.xml", core(title))]:
            info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))   # fixed: reproducible bytes
            info.compress_type = zipfile.ZIP_DEFLATED
            z.writestr(info, data)
    return buf.getvalue()


def build():
    guidelines = pk.load(CONTENT / "Registry/guidelines.json")
    card_titles = {p.stem: pk.load(p)["title"] for p in (CONTENT / "Cards").glob("*.json")}
    calcs = pk.calc_titles()
    files, combined = {}, []
    for card, ids in pk.cards_with_keys():
        keys = [pk.load(CONTENT / "Keys" / f"{k}.json") for k in ids]
        files[TREES / f"{card['id']}.docx"] = docx(f"{card['title']} — decision tree",
                                                   sheet(card, keys, guidelines, card_titles, calcs, True))
        combined += sheet(card, keys, guidelines, card_titles, calcs, not combined)
    files[COMBINED] = docx("HepReference — decision trees", combined)
    return files


def main(argv):
    files = build()
    stale = [p for p, data in files.items() if not p.exists() or p.read_bytes() != data]
    orphans = sorted(p for p in TREES.glob("*.docx") if p not in files)
    if "--check" in argv:
        bad = [str(p.relative_to(ROOT)) for p in stale + orphans]
        if bad:
            print("PRINT TREES STALE — run python3 tools/print_trees.py and commit print/:\n  " + "\n  ".join(bad))
            return 1
        print(f"PRINT TREES OK ({len(files) - 1} trees)")
        return 0
    TREES.mkdir(parents=True, exist_ok=True)
    for p in stale:
        p.write_bytes(files[p])
        print(f"wrote {p.relative_to(ROOT)}")
    for p in orphans:
        p.unlink()
        print(f"removed {p.relative_to(ROOT)}")
    if not stale and not orphans:
        print("PRINT TREES up to date")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
