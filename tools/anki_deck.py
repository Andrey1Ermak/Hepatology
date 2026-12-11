#!/usr/bin/env python3
"""Anki deck from the app's content (D-2026-12-10-3, D-2026-12-10-4).

One collection deck, HepReference.apkg, with a subdeck per app card. A card
with a decision key is taught top-down, like reading the tree, in four
subdecks that Anki serves in order (numbered names; gather new cards by deck):

  0 Intro     intro_overview  the whole key as a tree, to read
              intro_tour      step by step: what has been passed → which step comes next
  1 Map       key_map         cloze: the steps in order, each reached from which answer
              map_recall      walk the whole key in your head → the tree
  2 Branches  key_step        cloze: one step, each answer's destination hidden in turn
              key_fwd         answer at a step → what to do, with urgency
              key_next        answer that continues → which step is next
  3 Details   key_notes, key_rev (outcome → situations), workup, dontmiss, list,
              pearl, case, guideline, table, note, norm

Every key note from level 1 on shows a "you are here" map: the steps passed,
the answer taken at each, the current step. Cards without a key keep their
notes in the card's own deck.

Built only from the JSON the app ships (Content/Cards, Keys, Registry). Each
note has a stable GUID (card + type + JSON position): importing a newer .apkg
updates notes already in Anki and keeps their review history.

    python3 tools/anki_deck.py           # rebuild if any note changed
    python3 tools/anki_deck.py --check   # exit 1 if the deck is stale (CI)

Output: anki/HepReference.apkg, anki/cards/<card_id>.md (readable preview for
review on GitHub), anki/state.json (content hash and modification time of
every note). Standard library only (sqlite3 + zipfile).
"""
import hashlib
import html
import json
import re
import sqlite3
import sys
import tempfile
import time
import zipfile
from collections import deque
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import print_keys as pk  # noqa: E402  (same folder; numbering, sources, categories)

ROOT = pk.ROOT
CONTENT = pk.CONTENT
OUT = ROOT / "anki"
DECKS = OUT / "decks"
PREVIEW = OUT / "cards"
STATE = OUT / "state.json"
COMBINED = OUT / "HepReference.apkg"
SKIP_CARDS = {"about"}

BASIC_ID = 1733800000001
CLOZE_ID = 1733800000002
LEVELS = {0: "0 Intro", 1: "1 Map", 2: "2 Branches", 3: "3 Details"}
PILL = {k: (label.upper(), bg, fg) for k, (label, bg, fg) in pk.PILL.items()}

CSS = """
.card { font-family: "Avenir Next", Avenir, -apple-system, "Segoe UI", sans-serif; font-size: 19px;
  line-height: 1.42; text-align: left; color: #1A1A1A; background: #FFFFFF; padding: 4px 6px; }
.nightMode.card, .night_mode .card { color: #ECEEF1; background: #121417; }
.ctx { font-weight: 700; font-size: 12px; letter-spacing: 1px; text-transform: uppercase; color: #2E5A88; }
.badge { background: #8C1C1C; color: #FFFFFF; padding: 0 4px; border-radius: 2px; margin-right: 4px; }
.path { margin: 6px 0; padding: 6px 8px; background: #F2F2F2; border-left: 3px solid #1B355E;
  font-size: 15px; color: #555555; }
.path b { color: #1A1A1A; font-weight: 600; }
.step { font-weight: 700; color: #1B355E; margin-top: 8px; }
.num { background: #1B355E; color: #FFFFFF; padding: 0 5px; border-radius: 2px; margin-right: 6px; }
.q { font-style: italic; font-weight: 600; color: #1B355E; }
.label { font-weight: 700; margin: 6px 0; }
.ask { font-style: italic; color: #555555; margin-top: 8px; }
.pill { font-weight: 700; font-size: 12px; letter-spacing: .6px; padding: 1px 5px; border-radius: 3px; margin-right: 6px; }
.xref { font-style: italic; color: #2E5A88; font-size: 15px; }
ul { margin: 4px 0; padding-left: 20px; }
li { margin: 2px 0; }
.note-crit { background: #F6D2D2; border-left: 3px solid #B22222; padding: 2px 6px; }
.note-warn { background: #FBEFBE; border-left: 3px solid #D97A0B; padding: 2px 6px; }
.note-info { background: #DCE6F1; border-left: 3px solid #1B355E; padding: 2px 6px; }
.k-pearl { color: #1E7A33; font-weight: 700; font-size: 12px; letter-spacing: 1px; }
.k-pitfall { color: #B22222; font-weight: 700; font-size: 12px; letter-spacing: 1px; }
.teach { font-style: italic; color: #555555; margin-top: 8px; }
.verdict { font-weight: 700; font-size: 12px; padding: 1px 5px; border-radius: 3px; }
.v-aligned { background: #1E7A33; color: #FFFFFF; } .v-differs { background: #D97A0B; color: #1A1A1A; }
.v-material { background: #B22222; color: #FFFFFF; } .v-gap { background: #8A939B; color: #1A1A1A; }
.cloze { font-weight: 700; color: #1B355E; }
.lvl { font-weight: 700; font-size: 11px; letter-spacing: 1px; color: #555555; margin: 2px 0 6px; }
.map { margin: 6px 0 8px; padding: 6px 8px; background: #F2F2F2; border-left: 3px solid #1B355E; font-size: 14px; }
.mrow { margin: 2px 0; color: #555555; }
.mrow .ans { color: #1A1A1A; font-weight: 600; }
.mrow.here { color: #1B355E; font-weight: 700; font-size: 16px; margin-top: 4px; }
.mapans { font-size: 15px; margin: -4px 0 10px 8px; }
.via { font-size: 15px; margin: 2px 0 6px; }
.lt { font-weight: 700; color: #1B355E; font-size: 13px; }
.treebox { font-size: 14px; line-height: 1.35; }
.tstep { font-weight: 700; color: #1B355E; margin-top: 6px; }
ul.tree { list-style: none; margin: 2px 0 4px 6px; padding-left: 10px; border-left: 2px solid #D4D7DB; }
ul.tree li { margin: 4px 0; }
.extra { margin-top: 10px; }
.src { margin-top: 14px; padding-top: 4px; border-top: 1px solid #D4D7DB; font-style: italic; font-size: 12px; color: #555555; }
.nightMode .path, .night_mode .path { background: #1E2227; color: #A3A8AE; border-left-color: #9DB7DE; }
.nightMode .path b, .night_mode .path b { color: #ECEEF1; }
.nightMode .step, .nightMode .q, .nightMode .cloze, .night_mode .step, .night_mode .q, .night_mode .cloze { color: #9DB7DE; }
.nightMode .ctx, .nightMode .xref, .night_mode .ctx, .night_mode .xref { color: #8FB0DA; }
.nightMode .map, .night_mode .map { background: #1E2227; border-left-color: #9DB7DE; }
.nightMode .mrow, .night_mode .mrow, .nightMode .lvl, .night_mode .lvl { color: #A3A8AE; }
.nightMode .mrow .ans, .night_mode .mrow .ans { color: #ECEEF1; }
.nightMode .mrow.here, .night_mode .mrow.here, .nightMode .lt, .night_mode .lt, .nightMode .tstep, .night_mode .tstep { color: #9DB7DE; }
.nightMode ul.tree, .night_mode ul.tree { border-left-color: #3A4048; }
.nightMode .num, .night_mode .num { background: #9DB7DE; color: #121417; }
.nightMode .note-crit, .night_mode .note-crit { background: #3A1F21; }
.nightMode .note-warn, .night_mode .note-warn { background: #3A2F17; }
.nightMode .note-info, .night_mode .note-info { background: #1C2A3F; }
.nightMode .ask, .nightMode .teach, .nightMode .src, .night_mode .ask, .night_mode .teach, .night_mode .src { color: #A3A8AE; }
"""


# ---------- text ----------

def esc(s):
    """HTML-escape card text; **bold** stays bold (CardMarkup.swift); drop phone markup and backticks."""
    text = html.escape(re.sub(r"\[/?m\]", "", s or "").replace("`", ""), quote=False)
    text = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", text)
    return text.replace("\n", "<br>").replace("\t", " ")


def cloze(n, inner):
    # "::" would start a hint and "}}" would close the deletion early.
    return "{{c%d::%s}}" % (n, inner.replace("::", ": :").replace("}}", "} }"))


def strip(s):
    s = re.sub(r"\{\{c\d+::(.*?)\}\}", r"[\1]", s, flags=re.S)
    s = re.sub(r"<br\s*/?>|</li>|</div>|<ul[^>]*>", "\n", s)
    s = re.sub(r"<li>", "- ", s)
    s = s.replace("</span>", " ")
    s = html.unescape(re.sub(r"<[^>]+>", "", s))
    return "\n".join(re.sub(r" {2,}", " ", ln).strip() for ln in s.split("\n")).strip()


def pill(kind):
    if kind not in PILL:
        return ""
    label, bg, fg = PILL[kind]
    return f'<span class="pill" style="background:{bg};color:{fg}">{label}</span>'


def ul(items):
    return "<ul>" + "".join(f"<li>{i}</li>" for i in items) + "</ul>" if items else ""


# ---------- notes from one card ----------

class CardNotes:
    def __init__(self, card, ctx):
        self.card, self.ctx = card, ctx
        self.cid = card["id"]
        self.notes = []
        self.titles, self.calcs = ctx["titles"], ctx["calcs"]
        cat = card.get("cat", "ref")
        cats = [c for c, _ in pk.CATEGORIES]
        num = cats.index(cat) + 1 if cat in cats else 0
        catname = dict(pk.CATEGORIES).get(cat, cat)
        roman = pk.ROMAN[num - 1] if num else ""
        # Numbered names: Anki sorts decks by name and gathers new cards deck by deck,
        # so the numbers keep app order (category, card) and level order (0 → 3).
        self.deck = f"HepReference::{num:02d} {catname}::{ctx['pos'][self.cid]:02d} {card['title']}"
        self.has_key = any(b.get("t") == "key" and b.get("key_id") in ctx["keys"] for b in card.get("blocks", []))
        self.head = f'<div class="ctx"><span class="badge">{roman}</span>{html.escape(card["title"])}</div>'
        line, checked = pk.source_line(card, ctx["guidelines"])
        self.source = html.escape(f"{card['title']} · {line}" + (f" · {checked}" if checked else ""))

    def add(self, kind, local_id, model, f1, f2, where="", level=3):
        guid = "hep:" + hashlib.sha1(f"{self.cid}|{kind}|{local_id}".encode()).hexdigest()[:16]
        src = self.source + (f" · {html.escape(where)}" if where else "")
        deck = self.deck + (f"::{LEVELS[level]}" if self.has_key else "")
        self.notes.append({
            "guid": guid, "model": model, "fields": [f1, f2, src], "deck": deck,
            "tags": ["HepReference", f"hep::card::{self.cid}", f"hep::type::{kind}",
                     f"hep::cat::{self.card.get('cat', 'ref')}", f"hep::level::{level}"],
            "kind": kind, "level": level,
        })

    def links(self, obj):
        out = []
        if obj.get("link_card_id"):
            c = obj["link_card_id"]
            out.append(f'<span class="xref">▸ card: {html.escape(self.titles.get(c, c))}</span>')
        if obj.get("link_calc_id"):
            c = obj["link_calc_id"]
            out.append(f'<span class="xref">▸ calculator: {html.escape(obj.get("link_label") or self.calcs.get(c, c))}</span>')
        return " ".join(out)

    def note_items(self, notes):
        out = []
        for n in notes:
            k = n.get("k")
            text = esc(n["text"]) + (" " + self.links(n) if self.links(n) else "")
            out.append(f'<span class="note-{k}">{text}</span>' if k in ("crit", "warn", "info") else text)
        return out

    # ----- decision key -----

    def key(self, key):
        steps = {s["id"]: s for s in key["steps"]}
        order, num = pk.numbering(key)
        where_key = f"Content/Keys/{key['id']}.json"
        # First path from the start to each step (BFS parent): the situation so far.
        path = {key["start"]: []}
        q = deque([key["start"]])
        while q:
            sid = q.popleft()
            for j, o in enumerate(steps[sid]["options"]):
                n = o.get("next")
                if n in steps and n not in path:
                    path[n] = path[sid] + [(sid, j)]
                    q.append(n)
        came_from = {}
        for sid in order:
            for j, o in enumerate(steps[sid]["options"]):
                if o.get("next"):
                    came_from.setdefault(o["next"], []).append((sid, j))

        def letter(sid, j):
            return f"{num[sid]}{chr(97 + j)}"

        def badge(sid):
            return f'<span class="num">{num[sid]}</span>'

        def here_map(sid, show_here=True):
            """'You are here': the steps already passed with the answer taken, then this step."""
            rows = [f'<div class="mrow">{badge(p)}{esc(steps[p]["h"])}'
                    f'<span class="ans"> — {esc(steps[p]["options"][j]["label"])}</span></div>'
                    for p, j in path.get(sid, [])]
            if show_here:
                rows.append(f'<div class="mrow here">▶ {badge(sid)}{esc(steps[sid]["h"])}</div>')
            return f'<div class="map">{"".join(rows)}</div>' if rows else ""

        def step_html(sid):
            s = steps[sid]
            return (f'<div class="step">{badge(sid)}{esc(s["h"])}</div>'
                    f'<div class="q">{esc(s["q"])}</div>')

        def dest_html(o, short=False):
            parts = []
            out = o.get("out")
            if out:
                bold = out.get("kind") in ("picu", "floor")
                text = f"<b>{esc(out['text'])}</b>" if bold else esc(out["text"])
                parts.append(f"{pill(out.get('kind'))}{text}" + ("" if short else " " + self.links(out)))
                if not short:
                    parts.append(ul(self.note_items(out.get("notes", []))))
            n = o.get("next")
            if n in steps:
                # The caller writes the arrow before the destination; a second one only after an outcome.
                then = " then → " if out else ""
                parts.append(f'{then}{badge(n)}{esc(steps[n]["h"])}')
            return "".join(parts)

        # Where a step is drawn in the tree: under the first answer that leads to it without an
        # outcome of its own (the main "well" branch), else under the first answer that leads to it.
        home = {n: next((pj for pj in c if not steps[pj[0]]["options"][pj[1]].get("out")), c[0])
                for n, c in came_from.items()}

        def tree_html():
            """The whole key as a compact nested tree for the phone (same numbering as print/)."""
            done = set()

            def walk(sid):
                done.add(sid)
                s = steps[sid]
                items = []
                for j, o in enumerate(s["options"]):
                    n = o.get("next")
                    sub = ""
                    if n in steps and n not in done and home.get(n) == (sid, j):
                        sub = walk(n)
                        dest = dest_html({"out": o["out"]}, short=True) if o.get("out") else ""
                    else:
                        dest = dest_html(o, short=True)
                    arrow = f" → {dest}" if dest else ""
                    items.append(f'<li><span class="lt">{letter(sid, j)}</span> {esc(o["label"])}{arrow}{sub}</li>')
                return (f'<div class="tstep">{badge(sid)}{esc(s["h"])}</div>'
                        f'<ul class="tree">{"".join(items)}</ul>')
            return f'<div class="treebox">{walk(key["start"])}</div>'

        whole = tree_html()
        heads = " → ".join(esc(steps[sid]["h"]) for sid in order[:6]) + (" → …" if len(order) > 6 else "")

        # ----- level 0: intro -----
        self.add("intro_overview", key["id"], "basic",
                 self.head + '<div class="lvl">OVERVIEW · read the whole key</div>'
                 f'<div class="ask">{len(order)} steps. It asks, in order: {heads}</div>',
                 whole, where_key, level=0)
        for k, sid in enumerate(order):
            s = steps[sid]
            if k == 0:
                front = (self.head + '<div class="lvl">TOUR · step 1</div>'
                         '<div class="ask">Where does the key start — what does it ask first?</div>')
            else:
                frm = came_from.get(sid, [])
                via = "<br>".join(f'{badge(p)}{esc(steps[p]["h"])} — <b>{esc(steps[p]["options"][j]["label"])}</b>'
                                  for p, j in frm)
                front = (self.head + f'<div class="lvl">TOUR · step {num[sid]} of {len(order)}</div>'
                         + here_map(sid, show_here=False)
                         + f'<div class="ask">Reached from:</div><div class="via">{via}</div>'
                         '<div class="ask">What does the key ask next?</div>')
            back = step_html(sid) + ul([f'<span class="lt">{letter(sid, j)}</span> {esc(o["label"])} → {dest_html(o, short=True)}'
                                        for j, o in enumerate(s["options"])])
            self.add("intro_tour", f"{key['id']}|{sid}", "basic", front, back,
                     f"{where_key} · step {num[sid]}", level=0)

        # ----- level 1: map -----
        rows = [f'{badge(order[0])}{esc(steps[order[0]]["h"])} <i>(start)</i>']
        for k, sid in enumerate(order[1:], start=1):
            frm = ", ".join(f"{letter(p, j)} {esc(steps[p]['options'][j]['label'])}" for p, j in came_from.get(sid, []))
            rows.append(f'{badge(sid)}{cloze(k, esc(steps[sid]["h"]))} <i>← {frm}</i>')
        if len(order) > 1:
            self.add("key_map", key["id"], "cloze",
                     self.head + '<div class="lvl">MAP · the steps in order</div>' + "<br>".join(rows), "",
                     where_key, level=1)
        self.add("map_recall", key["id"], "basic",
                 self.head + '<div class="lvl">MAP · walk it in your head</div>'
                 '<div class="ask">Say the whole key to yourself: every step, every answer, where each leads. '
                 'Then turn over and check.</div>',
                 whole, where_key, level=1)

        # ----- level 2: branches -----
        by_out = {}
        for sid in order:
            s = steps[sid]
            where = f"{where_key} · step {num[sid]}"
            for j, o in enumerate(s["options"]):
                lid = f"{key['id']}|{sid}|{j}"
                situation = (self.head + here_map(sid) + f'<div class="q">{esc(s["q"])}</div>'
                             f'<div class="label"><span class="lt">{letter(sid, j)}</span> {esc(o["label"])}</div>')
                if o.get("out"):
                    self.add("key_fwd", lid, "basic", situation + '<div class="ask">What do you do?</div>',
                             dest_html(o), f"{where}{chr(97 + j)}", level=2)
                    by_out.setdefault(o["out"]["text"], []).append((sid, j, o))
                elif o.get("next") in steps:
                    self.add("key_next", lid, "basic", situation + '<div class="ask">Where does this lead next?</div>',
                             "→ " + dest_html(o), f"{where}{chr(97 + j)}", level=2)
            rows = [f'<span class="lt">{letter(sid, j)}</span> {esc(o["label"])} → {cloze(j + 1, dest_html(o))}'
                    for j, o in enumerate(s["options"])]
            self.add("key_step", f"{key['id']}|{sid}", "cloze",
                     self.head + here_map(sid) + f'<div class="q">{esc(s["q"])}</div>' + "<br>".join(rows),
                     esc(s.get("hint", "")), where, level=2)

        # ----- level 3: details -----
        for sid in order:
            s = steps[sid]
            if s.get("notes"):
                self.add("key_notes", f"{key['id']}|{sid}", "basic",
                         self.head + here_map(sid) + '<div class="ask">What do you check or keep in mind at this step?</div>',
                         ul(self.note_items(s["notes"])), f"{where_key} · step {num[sid]}", level=3)
        for text, hits in by_out.items():
            sid0, j0, o0 = hits[0]
            front = (self.head + '<div class="ask">Which situation leads to this outcome?</div>'
                     f'<div class="label">{pill(o0["out"].get("kind"))}{esc(text)}</div>')
            back = "".join(here_map(sid, show_here=False)
                           + f'<div class="mapans">{badge(sid)}{esc(steps[sid]["h"])} — <b>{esc(o["label"])}</b></div>'
                           for sid, j, o in hits)
            self.add("key_rev", f"{key['id']}|{hashlib.sha1(text.encode()).hexdigest()[:10]}", "basic",
                     front, back, where_key, level=3)

    # ----- other blocks -----

    def workup(self, b, bi):
        for gi, g in enumerate(b.get("groups", [])):
            items = "<br>".join(f"▪ {cloze(i + 1, esc(it))}" for i, it in enumerate(g["items"]))
            self.add("workup", f"{bi}|{gi}", "cloze",
                     self.head + f'<div class="step">{esc(b.get("h", "First contact"))} — {esc(g["label"])}</div>' + items, "")

    def list_block(self, b, bi):
        h = b.get("h", "")
        items = b.get("items", [])
        dont_miss = h.lower().startswith("don't miss")
        strings = [(i, it) for i, it in enumerate(items) if isinstance(it, str)]
        if strings:
            rows = []
            for n, (i, it) in enumerate(strings, start=1):
                if dont_miss and " — " in it:
                    head, tail = it.split(" — ", 1)
                    rows.append(f"▪ {cloze(n, esc(head))} — {esc(tail)}")
                else:
                    rows.append(f"▪ {cloze(n, esc(it))}")
            self.add("dontmiss" if dont_miss else "list", f"{bi}", "cloze",
                     self.head + f'<div class="step">{esc(h)}</div>' + "<br>".join(rows), "")
        for i, it in enumerate(items):
            if isinstance(it, dict):
                self.add("list", f"{bi}|{i}", "basic",
                         self.head + f'<div class="step">{esc(h)}</div><div class="label">{esc(it["t"])}</div>',
                         ul([esc(s) for s in it.get("sub", [])]))

    def pearls(self, b, bi):
        for i, p in enumerate(b.get("items", [])):
            text = p["text"]
            m = re.search(r": | — |\. ", text)
            cue = text[: m.start() + (1 if m.group() == ". " else 0)] if m and m.start() < 140 else text[:90]
            k = p.get("k", "pearl")
            self.add("pearl", f"{bi}|{i}", "basic",
                     self.head + f'<div class="k-{k}">{k.upper()}</div><div class="label">{esc(cue)} …</div>',
                     esc(text))

    def cases(self, b):
        for cid in b.get("case_ids", []):
            c = self.ctx["cases"].get(cid)
            if c:
                self.add("case", cid, "basic",
                         self.head + f"<div>{esc(c['stem'])}</div><div class=\"label\">{esc(c['question'])}</div>",
                         esc(c["answer"]) + (f'<div class="teach">{esc(c["teaching"])}</div>' if c.get("teaching") else ""))

    def guidelines(self, b, bi):
        g = self.ctx["gl_by_id"]
        for i, r in enumerate(b.get("rows", [])):
            pos = [f"<b>{html.escape(g[k]['society'] + ' ' + str(g[k]['year'])) if k in g else html.escape(k)}:</b> {esc(v)}"
                   for k, v in r.get("positions", {}).items()]
            v = r.get("verdict", "")
            back = (f'<span class="verdict v-{v}">{v.upper()}</span>' + ul(pos)
                    + (f'<div class="teach">{esc(r["note"])}</div>' if r.get("note") else ""))
            self.add("guideline", f"{bi}|{i}", "basic",
                     self.head + f'<div class="step">Guidelines: {esc(r["topic"])}</div>'
                     '<div class="ask">What does each society say — do they agree?</div>', back)

    def table(self, b, bi):
        head = b.get("head", [])
        for i, r in enumerate(b.get("rows", [])):
            if len(r) < 2:
                continue
            ask = " · ".join(esc(x) for x in head[1:]) if len(head) > 1 else "?"
            self.add("table", f"{bi}|{i}", "basic",
                     self.head + f'<div class="step">{esc(b.get("h", ""))}</div>'
                     f'<div class="label">{esc(r[0])}</div><div class="ask">{ask}?</div>',
                     ul([f"<b>{esc(head[c]) if c < len(head) else ''}</b> {esc(x)}" for c, x in enumerate(r) if c > 0]))

    def note(self, b, bi):
        if not b.get("h") or b.get("h", "").lower() == "red flags":
            return   # Red flags are carried by the decision key (every flag is a "sick" answer).
        self.add("note", f"{bi}", "basic",
                 self.head + f'<div class="step">{esc(b["h"])}</div><div class="ask">What is the point?</div>',
                 f'<span class="note-{b.get("k", "info")}">{esc(b.get("text", ""))}</span>')

    def norms(self, b, bi):
        for a in b.get("analytes", []):
            lab = self.ctx["labs"].get(a)
            if not lab:
                continue
            for i, band in enumerate(lab.get("bands", [])):
                who = band["age"] + (f", {'girls' if band['sex'] == 'F' else 'boys'}" if band.get("sex") else "")
                lim = []
                if band.get("low") is not None:
                    lim.append(f"low {band['low']}")
                if band.get("high") is not None:
                    lim.append(f"high {band['high']}")
                self.add("norm", f"{a}|{i}", "basic",
                         self.head + f'<div class="step">{esc(lab["name"])} ({esc(lab["unit"])})</div>'
                         f'<div class="label">{esc(who)}</div><div class="ask">Limits?</div>',
                         f"<b>{' · '.join(lim)} {esc(lab['unit'])}</b>"
                         f'<div class="teach">{esc(lab.get("note", ""))}</div>',
                         f"labs.json · {band.get('source', '')}")

    def build(self):
        for bi, b in enumerate(self.card.get("blocks", [])):
            t = b.get("t")
            if t == "key":
                k = self.ctx["keys"].get(b["key_id"])
                if k:
                    self.key(k)
            elif t == "workup":
                self.workup(b, bi)
            elif t == "list":
                self.list_block(b, bi)
            elif t == "pearls":
                self.pearls(b, bi)
            elif t == "case":
                self.cases(b)
            elif t == "guideline_compare":
                self.guidelines(b, bi)
            elif t == "table":
                self.table(b, bi)
            elif t == "note":
                self.note(b, bi)
            elif t == "lab_norms":
                self.norms(b, bi)
        guids = [n["guid"] for n in self.notes]
        if len(guids) != len(set(guids)):
            sys.exit(f"anki_deck: duplicate GUID in {self.cid}")
        return self.notes


def collect():
    guidelines = pk.load(CONTENT / "Registry/guidelines.json")
    ctx = {
        "guidelines": guidelines,
        "gl_by_id": {g["id"]: g for g in guidelines},
        "titles": {p.stem: pk.load(p)["title"] for p in (CONTENT / "Cards").glob("*.json")},
        "calcs": pk.calc_titles(),
        "cases": {c["id"]: c for c in pk.load(CONTENT / "Registry/cases.json")},
        "labs": {lab["id"]: lab for lab in pk.load(CONTENT / "Registry/labs.json")},
        "keys": {p.stem: pk.load(p) for p in (CONTENT / "Keys").glob("*.json")},
    }
    manifest = [e for e in pk.load(CONTENT / "manifest.json") if e["id"] not in SKIP_CARDS]
    ctx["pos"], seen = {}, {}
    for e in manifest:
        seen[e["cat"]] = seen.get(e["cat"], 0) + 1
        ctx["pos"][e["id"]] = seen[e["cat"]]
    decks = {}
    for entry in manifest:
        if entry["id"] in SKIP_CARDS:
            continue
        card = pk.load(CONTENT / "Cards" / f"{entry['id']}.json")
        notes = CardNotes(card, ctx).build()
        if notes:
            decks[card["id"]] = notes
    return decks


# ---------- .apkg (Anki collection schema 11) ----------

SCHEMA = """
CREATE TABLE col (id integer primary key, crt integer not null, mod integer not null, scm integer not null,
  ver integer not null, dty integer not null, usn integer not null, ls integer not null, conf text not null,
  models text not null, decks text not null, dconf text not null, tags text not null);
CREATE TABLE notes (id integer primary key, guid text not null, mid integer not null, mod integer not null,
  usn integer not null, tags text not null, flds text not null, sfld integer not null, csum integer not null,
  flags integer not null, data text not null);
CREATE TABLE cards (id integer primary key, nid integer not null, did integer not null, ord integer not null,
  mod integer not null, usn integer not null, type integer not null, queue integer not null, due integer not null,
  ivl integer not null, factor integer not null, reps integer not null, lapses integer not null, left integer not null,
  odue integer not null, odid integer not null, flags integer not null, data text not null);
CREATE TABLE revlog (id integer primary key, cid integer not null, usn integer not null, ivl integer not null,
  lastIvl integer not null, factor integer not null, time integer not null, type integer not null);
CREATE TABLE graves (usn integer not null, oid integer not null, type integer not null);
CREATE INDEX ix_notes_usn on notes (usn); CREATE INDEX ix_cards_usn on cards (usn);
CREATE INDEX ix_revlog_usn on revlog (usn); CREATE INDEX ix_cards_nid on cards (nid);
CREATE INDEX ix_cards_sched on cards (did, queue, due); CREATE INDEX ix_revlog_cid on revlog (cid);
CREATE INDEX ix_notes_csum on notes (csum);
"""


def h53(s):
    return int(hashlib.sha1(s.encode()).hexdigest()[:13], 16) + 1


def model(mid, name, mtype, fields, qfmt, afmt, mod):
    return {
        "id": mid, "name": name, "type": mtype, "mod": mod, "usn": -1, "sortf": 0, "did": 1, "tags": [], "vers": [],
        "css": CSS, "latexPre": "\\documentclass[12pt]{article}\\special{papersize=3in,5in}\\usepackage{amssymb,amsmath}\\pagestyle{empty}\\setlength{\\parindent}{0in}\\begin{document}",
        "latexPost": "\\end{document}", "latexsvg": False, "req": [[0, "any", [0]]],
        "flds": [{"name": f, "ord": i, "font": "Arial", "size": 20, "media": [], "rtl": False, "sticky": False}
                 for i, f in enumerate(fields)],
        "tmpls": [{"name": "Cloze" if mtype else "Card 1", "ord": 0, "qfmt": qfmt, "afmt": afmt,
                   "bqfmt": "", "bafmt": "", "did": None, "bfont": "", "bsize": 0}],
    }


def models(mod):
    return {
        str(BASIC_ID): model(BASIC_ID, "HepReference Basic", 0, ["Front", "Back", "Source"], "{{Front}}",
                             '{{FrontSide}}<hr id=answer>{{Back}}<div class="src">{{Source}}</div>', mod),
        str(CLOZE_ID): model(CLOZE_ID, "HepReference Cloze", 1, ["Text", "Extra", "Source"], "{{cloze:Text}}",
                             '{{cloze:Text}}<div class="extra">{{Extra}}</div><div class="src">{{Source}}</div>', mod),
    }


def deck_json(did, name, mod):
    return {"id": did, "name": name, "mod": mod, "usn": -1, "collapsed": False, "browserCollapsed": False,
            "desc": "", "dyn": 0, "conf": 1, "extendNew": 0, "extendRev": 0,
            "newToday": [0, 0], "revToday": [0, 0], "lrnToday": [0, 0], "timeToday": [0, 0]}


DCONF = {"1": {"id": 1, "name": "Default", "mod": 0, "usn": 0, "maxTaken": 60, "autoplay": True, "timer": 0,
               "replayq": True, "dyn": False,
               "new": {"bury": True, "delays": [1, 10], "initialFactor": 2500, "ints": [1, 4, 7], "order": 1,
                       "perDay": 20, "separate": True},
               "lapse": {"delays": [10], "leechAction": 0, "leechFails": 8, "minInt": 1, "mult": 0},
               "rev": {"bury": True, "ease4": 1.3, "fuzz": 0.05, "ivlFct": 1, "maxIvl": 36500, "minSpace": 1,
                       "perDay": 200}}}


def write_apkg(path, notes, state):
    mod = state["models_mod"]
    with tempfile.TemporaryDirectory() as tmp:
        db = Path(tmp) / "collection.anki2"
        con = sqlite3.connect(db)
        con.executescript(SCHEMA)
        decks = {"1": deck_json(1, "Default", 0)}
        for n in notes:
            # Parent decks too, so the hierarchy keeps its names.
            parts = n["deck"].split("::")
            for i in range(1, len(parts) + 1):
                name = "::".join(parts[:i])
                did = h53("deck|" + name)
                decks[str(did)] = deck_json(did, name, mod)
        conf = {"activeDecks": [1], "curDeck": 1, "newSpread": 0, "collapseTime": 1200, "timeLim": 0,
                "estTimes": True, "dueCounts": True, "curModel": None, "nextPos": len(notes) + 1,
                "sortType": "noteFld", "sortBackwards": False, "addToCur": True}
        con.execute("INSERT INTO col VALUES (1, ?, ?, ?, 11, 0, 0, 0, ?, ?, ?, ?, '{}')",
                    (1733788800, mod * 1000, mod * 1000, json.dumps(conf), json.dumps(models(mod)),
                     json.dumps(decks), json.dumps(DCONF)))
        for pos, n in enumerate(notes):
            nid = h53("note|" + n["guid"])
            nmod = state["notes"][n["guid"]][1]
            mid = CLOZE_ID if n["model"] == "cloze" else BASIC_ID
            sfld = strip(n["fields"][0])
            csum = int(hashlib.sha1(sfld.encode()).hexdigest()[:8], 16)
            con.execute("INSERT INTO notes VALUES (?, ?, ?, ?, -1, ?, ?, ?, ?, 0, '')",
                        (nid, n["guid"], mid, nmod, " " + " ".join(n["tags"]) + " ",
                         "\x1f".join(n["fields"]), sfld, csum))
            ords = sorted({int(x) - 1 for x in re.findall(r"\{\{c(\d+)::", n["fields"][0])}) if mid == CLOZE_ID else [0]
            did = h53("deck|" + n["deck"])
            for o in ords:
                con.execute("INSERT INTO cards VALUES (?, ?, ?, ?, ?, -1, 0, 0, ?, 0, 0, 0, 0, 0, 0, 0, 0, '')",
                            (h53(f"card|{n['guid']}|{o}"), nid, did, o, nmod, pos + 1))
        con.commit()
        con.close()
        path.parent.mkdir(parents=True, exist_ok=True)
        with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as z:
            for name, data in (("collection.anki2", db.read_bytes()), ("media", b"{}")):
                info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
                info.compress_type = zipfile.ZIP_DEFLATED
                z.writestr(info, data)


def preview(card_id, title, notes):
    counts = {}
    for n in notes:
        cards = len(set(re.findall(r"\{\{c(\d+)::", n["fields"][0]))) if n["model"] == "cloze" else 1
        counts[n["kind"]] = counts.get(n["kind"], 0) + cards
    lines = [f"# {title} — Anki preview", "",
             f"Generated by `tools/anki_deck.py` from the app's JSON — do not edit. "
             f"Import `anki/HepReference.apkg`.", "",
             f"**{len(notes)} notes · {sum(counts.values())} cards** · "
             + " · ".join(f"{k} {v}" for k, v in sorted(counts.items())), ""]
    for n in notes:
        lines.append(f"### {n['kind']} · `{n['guid']}`")
        q = strip(n["fields"][0]).replace("\n", "  \n")
        a = strip(n["fields"][1]).replace("\n", "  \n")
        lines.append(f"**Q.** {q}")
        if a:
            lines.append("")
            lines.append(f"**A.** {a}")
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


def digest(obj):
    return hashlib.sha256(json.dumps(obj, sort_keys=True, ensure_ascii=False).encode()).hexdigest()[:20]


def main(argv):
    decks = collect()
    titles = {cid: pk.load(CONTENT / "Cards" / f"{cid}.json")["title"] for cid in decks}
    old = pk.load(STATE) if STATE.exists() else {"models": "", "models_mod": 0, "notes": {}}
    models_hash = digest(CSS + json.dumps(models(0)))
    hashes = {n["guid"]: digest(n) for notes in decks.values() for n in notes}

    def note_stale(g):
        return old["notes"].get(g, [None])[0] != hashes[g]

    stale_previews = [cid for cid, notes in decks.items()
                      if not (PREVIEW / f"{cid}.md").exists()
                      or (PREVIEW / f"{cid}.md").read_text(encoding="utf-8") != preview(cid, titles[cid], notes)]
    # Only the one collection deck is kept in the project (author, 2026-12-10): no per-card .apkg.
    orphans = sorted([p for p in PREVIEW.glob("*.md") if p.stem not in decks]
                     + (sorted(DECKS.glob("*")) if DECKS.exists() else []))
    combined_stale = bool(old["models"] != models_hash or any(note_stale(g) for g in hashes)
                          or set(old["notes"]) - set(hashes) or not COMBINED.exists())

    if "--check" in argv:
        bad = [f"anki/cards/{c}.md" for c in stale_previews] + [str(p.relative_to(ROOT)) for p in orphans]
        if combined_stale:
            bad.append("anki/HepReference.apkg")
        if bad:
            print("ANKI STALE — run python3 tools/anki_deck.py and commit anki/:\n  " + "\n  ".join(bad))
            return 1
        n_cards = sum(len(set(re.findall(r"\{\{c(\d+)::", n["fields"][0]))) if n["model"] == "cloze" else 1
                      for notes in decks.values() for n in notes)
        print(f"ANKI OK ({len(decks)} card decks, {len(hashes)} notes, {n_cards} cards)")
        return 0

    now = int(time.time())
    state = {
        "models": models_hash,
        "models_mod": old["models_mod"] if old["models"] == models_hash and old["models_mod"] else now,
        # A note keeps its modification time until its content changes: Anki updates a note on
        # import only when the file's copy is newer.
        "notes": {g: (old["notes"][g] if not note_stale(g) else [h, now]) for g, h in sorted(hashes.items())},
    }
    PREVIEW.mkdir(parents=True, exist_ok=True)
    for cid in stale_previews:
        (PREVIEW / f"{cid}.md").write_text(preview(cid, titles[cid], decks[cid]), encoding="utf-8")
        print(f"wrote anki/cards/{cid}.md")
    for p in orphans:
        p.unlink()
        print(f"removed {p.relative_to(ROOT)}")
    if DECKS.exists() and not any(DECKS.iterdir()):
        DECKS.rmdir()
    if combined_stale:
        write_apkg(COMBINED, [n for notes in decks.values() for n in notes], state)
        print("wrote anki/HepReference.apkg")
    if stale_previews or orphans or combined_stale or state != old:
        STATE.write_text(json.dumps(state, indent=0, sort_keys=True) + "\n", encoding="utf-8")
    else:
        print("ANKI up to date")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
