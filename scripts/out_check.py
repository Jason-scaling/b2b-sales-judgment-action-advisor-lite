#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""External-output filter for English deliverables (reply text / one-pager HTML / audit notes).

Hard-fail on any hit (exit 1):
  1) Garbage characters: non-ASCII characters that are not Latin letters with accents, common
     punctuation, currency signs or Chinese characters (Cyrillic, Arabic, random symbols, etc.)
  2) Internal markers: internal paths (kb/ framework/ templates/ rules/ scripts/), version strings
     (v0.x.x), rule IDs (E-01 / R-02 / B-03 / C-01), gate/lock jargon (gate 3 / lock A / 闸 3),
     section refs (§0.12), library counts (54 dimensions), tool names (leak_check / out_check /
     data-int / SKILL.md / chain_check), HTML tag leakage (chgtag, class="...")
  3) Page jargon (HTML one-pagers only): "confidence level", "win rate", "win probability",
     "probability of closing", "least reliable evidence", and percentages (NN%) — write plain words.

Usage:
  python3 scripts/out_check.py <file> [file ...]          # external output (checks internal markers)
  python3 scripts/out_check.py --internal <file>          # internal doc: skip internal-marker rules
  printf '%s' "$reply" | python3 scripts/out_check.py -   # reply text via stdin
  python3 scripts/out_check.py --selftest                 # self-test the filter itself
"""
import re
import sys

ALLOW_EXTRA = set("€£¥$·—–“”‘’≤≥±≈•→↔×…·→✓✗★☐§®™©％°±①②③④⑤⑥⑦⑧⑨⑩")


def _allowed_char(ch):
    o = ord(ch)
    if o < 128:
        return True
    if 0x4E00 <= o <= 0x9FFF:  # Chinese characters (mixed notes)
        return True
    if 0x00C0 <= o <= 0x024F:  # Latin letters with accents
        return True
    if ch in ALLOW_EXTRA or ch in "，。、；：？（）「」『』《》〈〉【】｜＝＋　":
        return True
    if 0x2190 <= o <= 0x21FF or 0x2500 <= o <= 0x25FF:
        return True
    return False


INTERNAL = [
    (re.compile(r"(?:^|[^A-Za-z])kb/"), "internal path kb/"),
    (re.compile(r"framework/"), "internal path framework/"),
    (re.compile(r"templates/"), "internal path templates/"),
    (re.compile(r"(?:^|[^A-Za-z])rules/"), "internal path rules/"),
    (re.compile(r"scripts/"), "internal path scripts/"),
    (re.compile(r"\bv0\.\d+\.\d+"), "version v0.x.x"),
    (re.compile(r"(?:^|[^A-Za-z0-9])(?:RV|AP|DS|Jc|Rc|Oc|E|R|O|G|H|B|P|C|L|S|J)-\d{1,3}(?![0-9])"), "internal rule ID"),
    (re.compile(r"\b(?:gate|lock)\s*(?:[0-9]|[AB])\b", re.I), "gate / lock jargon"),
    (re.compile(r"闸位|闸\s*[0-9一二三四五六七八九]|锁\s*[AB]\b|母版"), "gate / lock / master Chinese jargon"),
    (re.compile(r"§\s*\d"), "section ref"),
    (re.compile(r"\b\d+\s*dimensions\b|自检\s*\d+\s*项|kb\s*\d+", re.I), "library count"),
    (re.compile(r"leak_check|out_check|data-int|SKILL\.md|chain_check|chgtag|class=\""), "internal tool / HTML leak"),
]

PAGE = [
    (re.compile(r"\bconfidence\s+level\b|\bwin\s+(?:rate|probability)\b|\bprobability\s+of\s+closing\b|\bleast\s+reliable\s+evidence\b", re.I), "page jargon (write plain confidence, not metrics)"),
    (re.compile(r"置信度|最弱证据|失效条件|证据链|成交概率"), "Chinese internal jargon"),
    (re.compile(r"\d+(?:\.\d+)?\s*[%％]"), "percentage on page"),
]


def find_bad_chars(text):
    return [(i, ch) for i, ch in enumerate(text) if not _allowed_char(ch)]


def line_of(text, idx, starts):
    lo, hi = 0, len(starts) - 1
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if starts[mid] <= idx:
            lo = mid
        else:
            hi = mid - 1
    return lo + 1


def strip_html(text):
    text = re.sub(r"<(style|script)[^>]*>.*?</\1>", " ", text, flags=re.S | re.I)
    return re.sub(r"<[^>]+>", " ", text)


def scan(text, internal=True, page=False):
    starts = [0] + [m.end() for m in re.finditer("\n", text)]
    problems = []
    for idx, ch in find_bad_chars(text):
        ln = line_of(text, idx, starts)
        seg = text[max(0, idx - 12):idx + 12].replace("\n", " ")
        problems.append((ln, "garbage", "U+%04X '%s' ... %s ..." % (ord(ch), ch, seg)))
    if internal:
        for pat, label in INTERNAL:
            for m in pat.finditer(text):
                ln = line_of(text, m.start(), starts)
                problems.append((ln, "internal", "%s: '%s'" % (label, m.group(0).strip())))
    if page:
        for pat, label in PAGE:
            for m in pat.finditer(text):
                ln = line_of(text, m.start(), starts)
                seg = text[max(0, m.start() - 12):m.end() + 12].replace("\n", " ")
                problems.append((ln, "jargon", "%s: '%s' ... %s ..." % (label, m.group(0), seg)))
    problems.sort()
    return problems


def check(path, internal=True):
    page = False
    if path == "-":
        text = sys.stdin.read()
        page = bool(re.search(r"<(?:section|html|body)\b", text, flags=re.I))
    else:
        with open(path, encoding="utf-8") as f:
            text = f.read()
        if path.lower().endswith((".html", ".htm")):
            page = True
            text = strip_html(text)
    return scan(text, internal=internal, page=page)


SELFTEST = [
    ("Let's confirm the pricing terms and send the updated quote today.", False, False),
    ("See kb/20 and framework/03 before writing the deal brief.", True, False),
    ("Check `templates/one-page-skeleton.html` for the layout.", True, False),
    ("We are stuck at gate 3 and lock A is not cleared.", True, False),
    ("Use rule E-01 to classify this discount push.", True, False),
    ("Section §0.12 explains the scope rule.", True, False),
    ("This comes from the 54 dimensions library.", True, False),
    ("Run leak_check.sh on the output first.", True, False),
    ("SKILL.md says we cannot promise delivery dates.", True, False),
    ("The span has class=\"chgtag\" left inside.", True, False),
    ("We mixed in some " + chr(0x0414) + " Cyrillic characters here.", True, False),
    ("Prix en euros : 48 000 € pour le WMS complet.", False, False),
    ("Quote: $48k upfront, or $20k + $4k staged billing after acceptance.", False, False),
    ("The file is saved at /Users/x/docs/one-pager-wms.html (Round 2).", False, False),
    ("We compared our WMS against their SaaS and ERP via API and CRM.", False, False),
    ("Confidence level: medium-high on this deal.", True, True),
    ("Confidence: Medium — still unverified.", False, True),
    ("Our win rate here is solid.", True, True),
    ("Probability of closing is high.", True, True),
    ("The least reliable evidence is his compliment on the demo.", True, True),
    ("There is a 70% chance we sign this month.", True, True),
    ("It is 70 percent on paper, let's verify.", False, True),
    ("当前置信度为中偏低，胜率七成。", True, True),
    ("按管线一页表走，E-01 也适用。", True, False),
    ("Confidence stays Medium and we hold the $48k scope.", False, True),
    ("Next step: call procurement on 01-05 about the $38k quote scope.", False, False),
    ("Action: ask for the $38k configuration sheet before offering $45k.", False, True),
]


def selftest():
    bad = 0
    for text, expect, page in SELFTEST:
        hit = bool(scan(text, internal=True, page=page))
        if hit != expect:
            bad += 1
            print("[FAIL] expected %s got %s: %s" % ("HIT" if expect else "CLEAN", "HIT" if hit else "CLEAN", text))
    print("[%s] self-test %d cases, %d mismatches" % ("OK" if not bad else "FAIL", len(SELFTEST), bad))
    return 1 if bad else 0


def main():
    args = list(sys.argv[1:])
    if "--selftest" in args:
        return selftest()
    internal = True
    if "--internal" in args:
        internal = False
        args.remove("--internal")
    if not args:
        print(__doc__)
        return 2
    bad_total = 0
    for p in args:
        probs = check(p, internal)
        bad_total += len(probs)
        name = "stdin" if p == "-" else p
        if not probs:
            print("[OK] %s" % name)
        else:
            print("[HIT %d] %s" % (len(probs), name))
            for ln, kind, msg in probs:
                print("  L%-4d %-8s %s" % (ln, kind, msg))
    return 1 if bad_total else 0


if __name__ == "__main__":
    sys.exit(main())
