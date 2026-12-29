# Evidence Ledger

> Append only — never delete or rewrite original quotes. One evidence entry = one citable thing the buyer said or one observable fact.
> **Independence**: multiple quotes from the same person in one setting, second-hand repeats of one meeting, repeated citations of one doc → count as **1 independent evidence**.
> **Freshness**: verbal attitudes / intent expire in **30 days**; older ones are marked `stale` and do not raise confidence.

| Evidence ID | Date | Source | Speaker (role) | Exact quote / observation | Signal type | Strength | Freshness | Against prior record | Linked hypothesis |
|---|---|---|---|---|---|---|---|---|---|
| E-01 | | | | | | | | | |
| E-02 | | | | | | | | | |

## How to fill

- **Exact quote**: verbatim, no paraphrase. Silence / delay / no reply → mark `[observation]`, strength always `weak`.
- **Signal type**: commitment / interest / avoidance / contradiction / power / competition / false positivity (may stack).
- **Strength**: `strong` (specific + verifiable + already happened) / `medium` (details, no commitment) / `weak` (opinion, attitude, hearsay, guess).
- **Freshness**: attitude/intent → `30 days (stale from MM-DD)`; stable facts like budget or process → `long-term (basis: file / notice)`; stale after 30 days not counted for confidence, background only after 90 days; downgrade immediately if contradicted by new signals.
- **Source**: file name or occasion (e.g. "12-08 call with Dir. Wang, 20 min").
- **Against prior record**: consistent with `06-people-promises.md` or prior judgment (`02-judgment.md`) → write "aligns with E-xx"; conflict → "contradicts E-xx / inconsistent with P-xx"; nothing to compare → "—". **Do not adjudicate conflicts here** — log them under `02-judgment.md` and adjudicate in judgment.
- **Facts only**: quote column holds only buyer's exact words or observable acts; your inference goes to the interpretation column of `02-judgment.md` tagged `inference`.

## Notes (add on each update)

- Weakest key evidence: <E-xx>, why
- Overlooked observations: <E-xx, E-xx — unanswered messages / unreturned requests>
- Freshness & independence: <which are stale; how many truly independent items remain after merging same-source quotes, and from whom>

## Raw materials (local only — never upload to public repos)

```
_local/2026-12-08-call-director.md
_local/2026-12-08-chat-screenshot-01.png
```
