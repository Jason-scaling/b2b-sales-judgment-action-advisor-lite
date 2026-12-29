#!/bin/sh
# Output leak check + layout gate for the English one-pager (HTML) and external text.
#
# Usage:
#   ./scripts/leak_check.sh <file.md|.html> [more files...]          # external output (strict)
#   ./scripts/leak_check.sh --internal --report <one-pager.html>     # internal judgment sheet + layout report
#   ./scripts/leak_check.sh --report <one-pager.html>                # layout report only
#
# Layout gate (all must pass to exit 0):
#   body words <= 750 (excluding fixed .sh / .lay / loop / 7-cell labels) · do-part (blocks 3+4) >= 58%
#   · block 4 largest · single-block word budgets (Read <=55, 1 <=40, 2 <=110, 3 <=85, 4 in 240-460, 5 <=80)
#   · goal line (Gap to close <=6 words / This move <=8 words)
#   · structure (div/svg balanced, no backticks, no data-int) · .loop flywheel bar present
#   · Revised tags (never on block 5; numbered blocks <=2 normally, <=3 only for {2,3,4} cross-stage chains)
#   · physical A4 single page via headless Chrome print-to-PDF (skipped with notice if Chrome missing)
#   · hard rules: skeleton placeholders left · This move stuffed with two actions · Key question >12 words
#     or repeated on page · bare money sums without units ($20+$4) · walk-away/stop round badge "High"
#     · stop date earlier than this round's agreed deadline or internal stop earlier than stop date.
# Exit codes: 0 clean & layout pass / 1 hit or layout fail / 2 usage error.
set -eu

if [ "$#" -eq 0 ]; then
  echo "Usage: $0 [--internal] [--report] <file.md|.html> [more files...]" >&2
  exit 2
fi

python3 - "$@" <<'PYEOF'
import re, sys, os, html as _html

report = False
internal = False
args = []
for a in sys.argv[1:]:
    if a == '--internal':
        internal = True
    elif a == '--report':
        report = True
    else:
        args.append(a)
if not args:
    print('Usage: leak_check.sh [--internal] [--report] <file> [more files...]', file=sys.stderr)
    sys.exit(2)

PATS = [
    (re.compile(r'(?<![A-Za-z])(?:kb/|rules/)|framework/|templates/|scripts/'), 'internal path'),
    (re.compile(r'(?<![A-Za-z0-9])(?:RV|AP|DS|Jc|Rc|Oc|E|R|O|G|H|B|P|C|L|S|J)-\d{1,3}\b'), 'internal rule ID'),
    (re.compile(r'(?<![A-Za-z0-9])#\d{2}\b'), 'internal sequence number'),
    (re.compile(r'\bgate\s*[0-9]\b|\block\s*[AB]\b|闸\s*\d|闸位|锁\s*[AB]'), 'gate / lock jargon'),
    (re.compile(r'母版|管线一页表|周会四问卡|回测卡|到期雷达|需求结构表|无据档'), 'Chinese internal template name'),
    (re.compile(r'§\s*\d|\d+\s*(?:dimensions|dims)\b|自检\s*\d+'), 'internal count / section ref'),
    (re.compile(r'leak_check|out_check|data-int|SKILL\.md|chain_check'), 'internal tool name'),
]

PAGE_PATS = [
    (re.compile(r'\bconfidence\s+level\b|\bwin\s+(?:rate|probability)\b|\bprobability\s+of\s+closing\b|least\s+reliable\s+evidence|failure\s+condition\s*:', re.I), 'internal jargon on page (say "Confidence" / "Least trusted line" instead)'),
    (re.compile(r'置信度|最弱证据|失效条件|证据链|成交概率'), 'internal jargon on page'),
    (re.compile(r'\d+(?:\.\d+)?\s*[%％]'), 'percentage on page (no percentages, no scoring)'),
    (re.compile(r'\bEffort:\s*L\d\b|\bL[1-5]\s+effort\b', re.I), 'internal effort-level code on page'),
]

BLOCK_NAMES = {'1': 'Snapshot', '2': 'Judgment', '3': 'Strategy', '4': 'Action', '5': 'Feedback'}
BUDGETS = {'Read': (0, 55), '1': (0, 40), '2': (0, 110), '3': (0, 85), '4': (240, 460), '5': (0, 80)}
BODY_MAX = 750


def _wcnt(x):
    t = _html.unescape(re.sub(r'<[^>]+>', ' ', x))
    return len(t.split())


def _norm(x):
    t = _html.unescape(re.sub(r'<[^>]+>', ' ', x))
    return re.sub(r'\s+', ' ', t).strip()


def _content_cnt(sec):
    y = re.sub(r'<div class="sh[^"]*">.*?</div>', '', sec, flags=re.S)
    y = re.sub(r'<div class="lay"[^>]*>.*?</div>', '', y, flags=re.S)
    y = re.sub(r'<div class="loop">.*?</div>', '', y, flags=re.S)
    y = re.sub(r'<b>[①②③④⑤⑥⑦][^<]*</b>', '', y)
    y = re.sub(r'<span class="kl">.*?</span>', '', y, flags=re.S)
    return _wcnt(y)


def _visible(path):
    raw = open(path, encoding='utf-8', errors='replace').read()
    if path.lower().endswith(('.html', '.htm')):
        raw = re.sub(r'<style\b.*?</style>|<script\b.*?</script>', '', raw, flags=re.S | re.I)
        raw = re.sub(r'<[^>]+>', '\n', raw)
        raw = _html.unescape(raw)
    return raw


def _find_chrome():
    import shutil
    mac = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
    if os.path.isfile(mac) and os.access(mac, os.X_OK):
        return mac
    for name in ('chromium', 'chromium-browser', 'google-chrome'):
        p = shutil.which(name)
        if p:
            return p
    return None


def _print_pages(path):
    import subprocess, tempfile
    chrome = _find_chrome()
    if not chrome:
        return None, 'physical page check skipped (Chrome/Chromium not found; verify one A4 page manually)'
    with tempfile.TemporaryDirectory(prefix='a4check-') as td:
        pdf = os.path.join(td, 'out.pdf')
        profile = os.path.join(td, 'profile')
        cmd = [chrome, '--headless', '--disable-gpu', '--no-sandbox',
               '--no-pdf-header-footer', '--user-data-dir=' + profile,
               '--print-to-pdf=' + pdf, os.path.abspath(path)]
        try:
            r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=60)
        except (OSError, subprocess.SubprocessError) as e:
            return None, 'physical page check skipped (print failed: %s)' % type(e).__name__
        data = open(pdf, 'rb').read() if os.path.isfile(pdf) else b''
        n = len(re.findall(rb'/Type\s*/Page\b', data))
        if not n:
            return None, 'physical page check skipped (no valid PDF, rc=%s)' % r.returncode
        return n, None


def _goal_check(s):
    over = []
    m = re.search(r'<div class="goal"[^>]*>(.*?)</div>', s, flags=re.S | re.I)
    if not m:
        return over
    goal = m.group(1)
    for cls, label, prefix, limit in (
        ('gap', 'Gap to close', 'Gap to close:', 6),
        ('t', 'This move', 'This move:', 8),
    ):
        el = re.search(r'class="gap"[^>]*>(.*?)</span>', goal, flags=re.S | re.I) if cls == 'gap' \
            else re.search(r'<b class="t"[^>]*>(.*?)</b>', goal, flags=re.S | re.I)
        if not el:
            continue
        txt = _norm(el.group(1))
        val = txt.split(prefix, 1)[1].strip() if prefix in txt else txt
        wc = len(val.split())
        if wc > limit:
            over.append('%s is %d words (limit %d): %s' % (label, wc, limit, val))
    return over


def _dkey(mmdd):
    m = re.match(r"(\d{1,2})-(\d{1,2})", mmdd)
    mo, da = int(m.group(1)), int(m.group(2))
    return (mo + 12 if mo <= 6 else mo, da)


def _hard_rules(s):
    import datetime
    body = s.split('<body>', 1)[1] if '<body>' in s else s
    errs = []

    # 0. skeleton placeholder text left behind (including Round 1 feedback cells)
    ph_pats = ['one-sentence read of the deal', 'what is second-hand or unverified',
               'met whom', 'not met whom', 'what numbers or whose sign-off are missing',
               'what he asks for', 'write one most important judgment here',
               'the one move for this meeting', 'write three speakable sentences here',
               'what counts as received', 'round number', 'customer name']
    compact_lower = re.sub(r'\s+', ' ', _html.unescape(re.sub(r'<[^>]+>', ' ', body))).lower()
    ph_left = [x for x in ph_pats if x in compact_lower]
    if ph_left:
        errs.append('Skeleton placeholder text left in output (%s); Round 1 without feedback writes short Pending / None / Baseline phrases' % '; '.join(ph_left[:3]))

    # 1. This move: single action
    mt = re.search(r'<b class="t"[^>]*>(.*?)</b>', body, flags=re.S)
    if mt:
        tv = _norm(mt.group(1))
        tv = tv.split('This move:', 1)[1].strip() if 'This move:' in tv else tv
        if re.search(r';|\s+(?:and\s+also|plus)\s+|\s+and\s+(?:ask|get|set|schedule|confirm|send|meet|call|pull|bring|secure|close|have|let|lock)\b', tv, re.I):
            errs.append('This move looks like two actions (%s): one round sets one action' % tv)

    # 2. Key question: <=12 words and appears only once on the page
    qm = re.search(r'<div class="q1"[^>]*>(.*?)</div>', body, flags=re.S)
    if qm:
        qraw = _norm(qm.group(1))
        qraw = re.sub(r'^Key question\s*', '', qraw, flags=re.I).strip()
        qm2 = re.search(r'[“"「](.*?)[”"」]', qraw, flags=re.S)
        q = (qm2.group(1) if qm2 else qraw).strip('“”"「」 ')
        vis_all = _norm(body)
        if len(q.split()) > 12:
            errs.append('Key question is %d words (limit 12): %s' % (len(q.split()), q))
        if len(q) >= 10 and vis_all.count(q) > 1:
            errs.append('Key question appears %d times on the page (must appear only once)' % vis_all.count(q))

    # 3. Money amounts: no bare number sums without units ($20 + $4)
    vtxt = _html.unescape(re.sub(r'<[^>]+>', ' ', body))
    for m in re.finditer(r'\$?(\d+(?:\.\d+)?)\s*([kKMm%]?)\s*[＋+]\s*\$?(\d+(?:\.\d+)?)\s*([kKMm%]?)', vtxt):
        ctx = vtxt[max(0, m.start() - 16):m.end() + 16]
        is_money_ctx = bool(re.search(r'\$|USD|price|budget|quote|payment|deposit|fee|upfront|balance|万|元|预算|报价', ctx, re.I))
        if is_money_ctx and not (m.group(2) and m.group(4)):
            errs.append('Bare money sum without units (%s): write full amounts e.g. $20k + $4k and state the total' % m.group(0).strip())

    # 4. Stop / walk-away round confidence badge at most Medium
    def grab(pat):
        m = re.search(pat, body, flags=re.S)
        return _norm(m.group(1)) if m else ''
    mb = grab(r'<div class="badge"[^>]*>(.*?)</div>')
    if 'High' in mb:
        txt = grab(r'<div class="lead"[^>]*>(.*?)</div>') + ' ' + grab(r'<div class="turn"[^>]*>(.*?)</div>') + ' ' + (grab(r'<b class="t"[^>]*>(.*?)</b>') or '')
        if re.search(r'walk\s+away|stop\s+(?:now|here)|put\s+(?:it|this|the\s+deal)\s+on\s+hold|budget\s+(?:is\s+)?closed|window\s+(?:is\s+)?closed', txt, re.I):
            errs.append('Stop / walk-away round badge reads "%s": on stop rounds confidence must be Medium or lower' % mb)

    # 5. Stop dates: stop date >= agreed action deadline; internal stop >= stop date
    stops = re.findall(r'<div class="stop"[^>]*>(.*?)</div>', body, flags=re.S)
    st_txt = [_norm(x) for x in stops]
    d1 = d2 = None
    if st_txt:
        m1 = re.search(r'(\d{1,2}-\d{1,2})', st_txt[0])
        if m1:
            d1 = m1.group(1)
    if len(st_txt) > 1:
        m2 = re.search(r'(\d{1,2}-\d{1,2})', st_txt[1])
        if m2:
            d2 = m2.group(1)
    if d1 and d2 and _dkey(d2) < _dkey(d1):
        errs.append('Internal pause date (%s) is earlier than stop date (%s)' % (d2, d1))

    rd = None
    mpd = re.search(r'<div class="pd"[^>]*>(.*?)</div>', body, flags=re.S)
    if mpd:
        mrd = re.search(r'(\d{1,2}-\d{1,2})', _norm(mpd.group(1)))
        if mrd:
            rd = mrd.group(1)
    scope_txt = ''
    ia = body.find('<div class="act">')
    if ia >= 0:
        ie = body.find('<div class="lay">', ia)
        scope_txt += _norm(body[ia:ie if ie > ia else ia + 800]) + ' '
    iw = body.find('<div class="wx-h">')
    if iw >= 0:
        ie = body.find('<div class="wx-lead">', iw)
        scope_txt += _norm(body[iw:ie if ie > iw else iw + 200])

    cands = []
    for m in re.finditer(r'(\d{1,2}-\d{1,2})', scope_txt):
        if m.group(1) != rd:
            cands.append((m.group(1), m.start()))
    if rd:
        wmap = {'Mon': 0, 'Tue': 1, 'Wed': 2, 'Thu': 3, 'Fri': 4, 'Sat': 5, 'Sun': 6}
        mm, dd = int(rd.split('-')[0]), int(rd.split('-')[1])
        try:
            base = datetime.date(2026, mm, dd)
        except ValueError:
            base = None
        if base:
            for m in re.finditer(r'\b(Mon|Tue|Wed|Thu|Fri|Sat|Sun)(?:day|nesday|rsday|urday)?\b', scope_txt):
                delta = (wmap[m.group(1)] - base.weekday()) % 7 or 7
                fut = base + datetime.timedelta(days=delta)
                cands.append(('%02d-%02d' % (fut.month, fut.day), m.start()))
    if d1:
        hard_dues = []
        for d, pos in sorted(cands, key=lambda x: _dkey(x[0])):
            if _dkey(d) <= _dkey(d1):
                continue
            ctx = scope_txt[max(0, pos - 12):pos + 24]
            if re.search(r'\b(?:by|before|no\s+later\s+than|deadline|due|cutoff|EOD)\b', ctx, re.I):
                hard_dues.append(d)
        if hard_dues:
            errs.append('Stop date (%s) is earlier than this round agreed action deadline (%s)' % (d1, hard_dues[0]))
    return errs


def do_report(path):
    try:
        s = open(path, encoding='utf-8').read()
    except OSError:
        return True
    if '<body>' not in s:
        return True
    body = s.split('<body>', 1)[1]
    secs = re.findall(r'<section\b[^>]*>.*?</section>', body, flags=re.S | re.I)
    first = body.find(secs[0]) if secs else len(body)
    head = body[:first]

    rows = []
    act_n = 0
    for sec in secs:
        m = re.search(r'<span class="sn">(\d+)</span>', sec)
        if 'class="lead"' in sec[:400] and not m:
            rows.append(('Read', 'Read (unnumbered)', sec, True))
        elif m:
            n = m.group(1)
            name = BLOCK_NAMES.get(n, 'Block %s' % n)
            rows.append((n, '%s %s' % (n, name), sec, True))
            if n in ('3', '4'):
                act_n += _content_cnt(sec)
        else:
            rows.append((None, 'Unnamed block', sec, True))

    print('── Layout report · %s' % os.path.basename(path))
    if _wcnt(head):
        print('   %-24s%5d words (header, not counted)' % ('Header', _wcnt(head)))
    over = []
    tag_blocks = []
    lead_tag = False
    by_key = {}
    for key, lab, sec, counted in rows:
        n = _content_cnt(sec) if counted else _wcnt(sec)
        by_key[key] = n
        print('   %-24s%5d words' % (lab, n))
        if key in BUDGETS:
            lo, hi = BUDGETS[key]
            if lo and n < lo:
                over.append('%s is %d words, below budget %d-%d' % (lab, n, lo, hi))
            if n > hi:
                over.append('%s is %d words, over budget max %d' % (lab, n, hi))
        if key == '5' and 'class="loop"' not in sec:
            over.append('Block 5 missing the flywheel bar (.loop skeleton line is required)')
        if counted and 'chgtag' in sec:
            if key == 'Read':
                lead_tag = True
            elif key in BLOCK_NAMES:
                tag_blocks.append(key)

    others = [v for k, v in by_key.items() if k != '4']
    if by_key.get('4', 0) and others and by_key['4'] <= max(others):
        over.append('Block 4 must be the largest block (currently %d words)' % by_key['4'])

    body_n = sum(_content_cnt(sec) for _, _, sec, counted in rows if counted)
    pct = (act_n / body_n * 100) if body_n else 0.0
    ok_body = 0 < body_n <= BODY_MAX
    ok_act = pct >= 58
    d_open, d_close = s.count('<div'), s.count('</div>')
    v_open, v_close = s.count('<svg'), s.count('</svg>')
    bt = s.count('`')
    di = s.count('data-int')
    ok_struct = (d_open == d_close) and (v_open == v_close) and bt == 0 and di == 0

    goal_over = _goal_check(s)
    print('   Goal line: %s' % ('FAIL: ' + '; '.join(goal_over) if goal_over else 'OK (Gap to close <=6w, This move <=8w)'))

    tags_ok = '5' not in tag_blocks and len(tag_blocks) <= 3 and (
        len(tag_blocks) <= 2 or set(tag_blocks) == {'2', '3', '4'})
    tag_msg = ','.join(tag_blocks) if tag_blocks else 'none'
    print('   Revised tags: Read=%s, numbered=[%s] (normal <=2; cross-stage {2,3,4} <=3; block 5 never %s)' % (
        'yes' if lead_tag else 'no', tag_msg, 'OK' if tags_ok else 'FAIL'))

    print('   Body total %d words (limit <=%d %s) · Do-part (3+4) %d words / %.1f%% (>=58%% %s)' % (
        body_n, BODY_MAX, 'OK' if ok_body else 'FAIL', act_n, pct, 'OK' if ok_act else 'FAIL'))
    print('   Structure: div %d/%d · svg %d/%d · backticks %d (need 0) · data-int %d (need 0) %s' % (
        d_open, d_close, v_open, v_close, bt, di, 'OK' if ok_struct else 'FAIL'))

    pages, skip_msg = _print_pages(path)
    if pages is None:
        print('   WARN %s' % skip_msg)
        ok_pages = True
    else:
        ok_pages = pages == 1
        if ok_pages:
            print('   Physical layout: headless Chrome PDF prints exactly 1 A4 page OK')
        else:
            over.append('Prints %d pages, exceeds 1 A4 page (compress block 2 detail and block 3/4 filler; never cut Read, current judgment, goal line, or stop line)' % pages)

    rule_errs = _hard_rules(s)
    if rule_errs:
        print('   Hard rules: FAIL: ' + ' | '.join(rule_errs))
    else:
        print('   Hard rules: OK (no placeholders / single action / unique question / money units / badge cap / stop order)')
    over.extend(rule_errs)
    for msg in over:
        print('   x %s' % msg)
    ok = ok_body and ok_act and ok_struct and tags_ok and ok_pages and not over and not goal_over
    if ok:
        print('   PASS: layout OK (words + 1 A4 page)', file=sys.stderr)
    else:
        print('   FAIL: layout failed - see block budgets, goal line, A4 pages, Revised tags above.', file=sys.stderr)
    return ok


report_fail = False
if report:
    for path in args:
        if path.endswith('.html'):
            if not do_report(path):
                report_fail = True

hits = 0
for path in args:
    if not os.path.isfile(path):
        print('Skip (not a file): %s' % path, file=sys.stderr)
        continue
    pats = PATS + PAGE_PATS if path.lower().endswith(('.html', '.htm')) else PATS
    for i, line in enumerate(_visible(path).splitlines(), 1):
        for pat, name in pats:
            if pat.search(line):
                print('%s:%d: [%s] %s' % (path, i, name, line.strip()))
                hits += 1
                break

mode = 'internal draft (--internal)' if internal else 'external output'
if hits:
    print('\nFAIL: %d line(s) hit (%s): remove internal paths, IDs, tool names, jargon or percentages from output.' % (hits, mode), file=sys.stderr)
    sys.exit(1)
if report_fail:
    print('\nFAIL: layout gate failed (%s): fix word budgets and physical 1-page A4 before sending.' % mode, file=sys.stderr)
    sys.exit(1)
print('PASS: clean (%s): no internal IDs, paths, tool names or forbidden terms in body.' % mode, file=sys.stderr)
PYEOF
