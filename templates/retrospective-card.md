# Retrospective Card (Calibration Ledger + Due Read-back)

> No separate project, no "dataset" needed. **Every time you ask, log one row; when due, come back with the result — that is calibration.**
> Prospective logging (judgment first, outcome later) beats hindsight memory because memory rewrites itself as "I knew it".
> **Hard rule — due read-back**: before each session, scan for `checkpoint ≤ today AND Actual result blank` → **ask result first** (Section 5).

## 1. Row format

| # | Date | Deal / context | Judgment then (one line) | Confidence | Failure condition (if X → wrong) | Checkpoint (by date, what) | Actual result | Verdict | Attribution | Calibration action |
|---|---|---|---|---|---|---|---|---|---|---|
| B-01 | 12-21 | Acme · WMS (sample) | Likely A+C (real process, contact unpersuaded) | Medium-Low | 7 days silent, still no time after asking → flip to B | By 12-28: gives report target / date? | | | | |

- **Failure condition vs checkpoint**: failure = "what flips the read"; checkpoint = "by what date, check what". **Both required.**
- **Reverse condition (REVERSE)**: one step beyond failure — "when THIS signal appears, do the opposite action" (judgment flip must land on action flip). Hard to write → judgment not thought through.
- **Actual result**: verbatim or observed behavior only, no explanations.
- **Verdict**: `hit` / `miss` / `insufficient info` (no testable event happened → exclude, do not force right/wrong).
- **Attribution**: action fail (wording/timing) / info fail (missing evidence) / process fail (window or threshold missed) / luck.
- **Feed back to rules**: on `hit` backed by a real deal, give the matching rule in `rules/README.md` evidence +1 (real deals only); on `miss` due to wrong judgment, add the reverse condition to that rule's counter-example notes. Calibration without rule feedback leaves judgment standing still.

## 2. Three ways to calibrate (lowest cost first)

| Way | How | Cost | Bias |
|---|---|---|---|
| **A Log as you go (best)** | Copy 3 lines per query → report result when due | 1 min | Best (prospective) |
| **B Retro on closed deals** | Pick 1–3 deals whose ending you know: give ONLY info known at the time, let tool judge, then reveal outcome | 10 min | Hindsight bias, but immediate signal |
| **C Bottleneck spot check** | At a block ask → check failure condition is concrete → next time state "last call hit/missed" | 0 | Lightweight |

For B: let it judge BEFORE you reveal the ending — otherwise it is reading answers off the key.

## 3. How to read results (no percentages)

1. Are High-confidence calls actually more accurate? (5 High calls, only 2 right → lower cap.)
2. Do failure conditions trigger early (before outcome), or only after? Measures flip discipline.
3. Same attribution ≥2 times → promote to rule in `rules/README.md`.

> Under 20 logged samples: qualitative review only. Small-sample hit-rate percentages fool yourself.

## 4. Three anti-self-deception rules

- **Append only**: never edit judged rows; new row for corrections.
- **Write before outcome**: judgment and failure condition fixed in advance.
- **Outcome ≠ process alone**: right read + buyer changed process ≠ your error; wrong read + lucky win ≠ you were right.

## 5. Due read-back (hard rule)

| When | What to do |
|---|---|
| Before each session | Scan this table + deal `06-people-promises.md`: due ≤ today and result blank → ask in ≤1 sentence first |
| Due day, no result | Mark `due-unreturned`, must ask before next contact |
| 7 days overdue, still blank | Verdict `insufficient info`, attribution `not tracked / not asked` — never count as hit or miss |
| Promise due | Check `06-people-promises.md` `P-xx` → `kept / broken / changed`; broken ones into `04-retro.md` |

Every judgment delivered must carry four items: **judgment · confidence · failure condition · checkpoint (date + what)**. Missing checkpoint = incomplete.
