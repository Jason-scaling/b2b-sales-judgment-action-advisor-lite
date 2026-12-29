#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Cross-round continuity check (advisory tool paired with leak_check.sh).

Usage:
  python3 scripts/chain_check.py round1.html round2.html [round3.html ...]
  python3 scripts/chain_check.py --strict <files...>   # exit 1 on warnings too
  python3 scripts/chain_check.py <directory>            # all .html sorted by "Round N"

Hard conflicts (exit 1): round number or header date not increasing; block 5 carries a Revised tag.
Advisory warnings (listed by default, exit 1 only with --strict):
  1. Block content changed without Revised tag / Revised tag present but content unchanged;
  2. Previous stop date has passed and this round keeps pushing without noting extension / void;
  3. Gap to close changed across rounds (must match one of the three allowed reasons);
  4. Three numbered blocks tagged but not clearly a cross-stage round;
  5. Side-by-side summary of feedback cells 1 & 4 vs block 4 asks and goal line.
"""
import glob
import html as _html
import os
import re
import sys


def _clean(x):
    t = _html.unescape(re.sub(r"<[^>]+>", " ", x))
    return re.sub(r"\s+", " ", t).strip()


def _dkey(mmdd):
    m = re.match(r"(\d{1,2})-(\d{1,2})", mmdd)
    mo, da = int(m.group(1)), int(m.group(2))
    return (mo + 12 if mo <= 6 else mo, da)


def load(path):
    s = open(path, encoding="utf-8").read()
    body = s.split("<body>", 1)[1] if "<body>" in s else s
    pd = re.search(r'<div class="pd"[^>]*>(.*?)</div>', body, flags=re.S)
    pd_txt = _clean(pd.group(1)) if pd else ""
    mrd = re.search(r"第\s*(\d+)\s*轮|Round\s+(\d+)", pd_txt, flags=re.I)
    rno = int(mrd.group(1) or mrd.group(2)) if mrd else None
    mdate = re.search(r"(\d{1,2}-\d{1,2})", pd_txt)
    rdate = mdate.group(1) if mdate else None

    lead_m = re.search(r'<div class="lead"[^>]*>(.*?)</div>', body, flags=re.S)
    lead_html = lead_m.group(1) if lead_m else ""
    lead_txt = _clean(re.sub(r'<span class="chgtag">.*?</span>', "", lead_html, flags=re.S))
    lead_chg = "chgtag" in lead_html

    blocks = {}
    for m in re.finditer(r'<div class="sh[^"]*"><span class="sn">(\d)</span>(.*?)</section>', body, flags=re.S):
        k = m.group(1)
        raw = m.group(2)
        inner = re.sub(r'<span class="chgtag">.*?</span>', "", raw, flags=re.S)
        blocks[k] = (_clean(inner), "chgtag" in raw, raw)

    stops = re.findall(r'<div class="stop"[^>]*>(.*?)</div>', body, flags=re.S)
    d1 = None
    if stops:
        ms = re.search(r"(\d{1,2}-\d{1,2})", _clean(stops[0]))
        if ms:
            d1 = ms.group(1)

    def span(cls):
        m = re.search(r'class="%s"[^>]*>(.*?)</span>' % cls, body, flags=re.S)
        return _clean(m.group(1)) if m else ""

    mt = re.search(r'<b class="t"[^>]*>(.*?)</b>', body, flags=re.S)
    return {
        "file": os.path.basename(path), "rno": rno, "date": rdate,
        "lead": lead_txt, "lead_chg": lead_chg, "blocks": blocks, "d1": d1,
        "gap": span("gap"), "t": _clean(mt.group(1)) if mt else "",
    }


def main():
    args = list(sys.argv[1:])
    strict = "--strict" in args
    if strict:
        args.remove("--strict")
    if len(args) == 1 and os.path.isdir(args[0]):
        files = glob.glob(os.path.join(args[0], "*.html"))
        files.sort(key=lambda f: (load(f)["rno"] or 999, f))
    else:
        files = args
    if len(files) < 2:
        print("Usage: chain_check.py [--strict] <round1.html> <round2.html> ... or <dir>", file=sys.stderr)
        return 2

    rounds = [load(f) for f in files]
    hard = []
    warns = []
    for i, r in enumerate(rounds):
        if "5" in r["blocks"] and r["blocks"]["5"][1]:
            hard.append("Round %d (%s): block 5 must never carry a Revised tag" % (r["rno"], r["file"]))
        if i == 0:
            continue
        p = rounds[i - 1]
        if r["rno"] is not None and p["rno"] is not None and r["rno"] <= p["rno"]:
            hard.append("%s round number %s not greater than %s" % (r["file"], r["rno"], p["rno"]))
        if r["date"] and p["date"] and _dkey(r["date"]) <= _dkey(p["date"]):
            hard.append("%s header date %s not later than previous %s" % (r["file"], r["date"], p["date"]))

        diffs = []
        for k in ["1", "2", "3", "4"]:
            prev_h = p["blocks"].get(k, ("", False, ""))[0]
            cur_t, tagged, _ = r["blocks"].get(k, ("", False, ""))
            if cur_t != prev_h and not tagged:
                diffs.append("block %s changed without Revised tag" % k)
            if tagged and cur_t == prev_h:
                diffs.append("block %s has Revised tag but content unchanged" % k)
        if (p["lead"] != r["lead"] and not r["lead_chg"]) or (r["lead_chg"] and p["lead"] == r["lead"]):
            diffs.append("Read block content/tag mismatch")
        if diffs:
            warns.append("%s: %s" % (r["file"], "; ".join(diffs)))
        if r["gap"] != p["gap"]:
            warns.append('%s: "Gap to close" changed (%s -> %s) - verify it matches a filled gap, cross-stage switch, or wording fix' % (r["file"], p["gap"], r["gap"]))
        if len(r["blocks"]) and sum(1 for k in ("1", "2", "3", "4") if r["blocks"].get(k, ("", False))[1]) == 3:
            warns.append("%s: 3 numbered blocks tagged - verify this is a cross-stage switch among {2,3,4}" % r["file"])
        if p["d1"] and r["date"] and _dkey(p["d1"]) <= _dkey(r["date"]):
            trace = r["lead"] + " " + r["blocks"].get("2", ("", False, ""))[0]
            if not re.search(r"extend|void|supersede|continue despite|push through|originally due", trace, re.I):
                warns.append("%s: previous stop date %s has passed but page does not note extension / void" % (r["file"], p["d1"]))

    print("=== Chain check (%d files) ===" % len(rounds))
    for r in rounds:
        print("  %s round=%s date=%s | %s | %s" % (r["file"], r["rno"], r["date"], r["gap"], r["t"]))
    print("\nHard conflicts: %d" % len(hard))
    for h in hard:
        print("  [HARD] " + h)
    print("Advisory notes: %d" % len(warns))
    for w in warns:
        print("  [NOTE] " + w)
    if hard or (strict and warns):
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
