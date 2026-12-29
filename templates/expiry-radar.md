# Expiry Radar (dated checkpoint schedule across deals)

> `retrospective-card.md` is the **ledger** (one row per judgment, full history); the radar is the **schedule** (only unreturned due items, sorted by date).
> This skill has no server timer — pair this radar with `scheduled-readback.md` so "due date" actually lands on a date.

## 1. One row per checkpoint

| Due date | Source | Deal | What to check (checkpoint) | Exact question to ask on due date | Status |
|---|---|---|---|---|---|
| 12-15 | B-03 / P-02 | Acme · WMS | Whether Dir. Wang gave report target / date | "Did Dir. Wang give you the report target and date?" | pending |
| 12-20 | B-03 | Acme · WMS | Stop line: still missing → downgrade | "It's 12-20: did you get process info? Downgrade per stop line if not." | pending |

- **Due date**: `MM-DD` (`YYYY-MM-DD` across years). Sort by source ID within same day.
- **Source**: retrospective row `B-xx` or promise `P-xx`.
- **What to check**: copy verbatim from `retrospective-card.md` / `06-people-promises.md`.
- **Exact question**: must be answerable **yes / no / date** — never "see how it goes".
- **Status**: `pending` → `due today` → `due-unreturned` → `returned` (verdict and attribution written back to retrospective card, never duplicated here).
- **After return**: mark `returned`, keep row until month-end cleanup — it is proof the checkpoint was verified.

## 2. When to scan

| Trigger | Action |
|---|---|
| Start of work (new material / retro / question) | Scan rows with `due ≤ today` and status not `returned` → **ask ≤1 sentence for result first**, then proceed |
| Daily morning batch (Prompt A in `scheduled-readback.md`) | List today's due + overdue-unreturned, ask one by one, fill on answer |
| After writing a new judgment / promise | Add a row here (align retrospective card + `06-people-promises.md` + radar — 3 places) |
| No result on due day | Mark `due-unreturned`; must ask before next contact |
| 7 days overdue, still no result | Verdict `insufficient info`, attribution "not tracked" |
| Every Monday | Archive returned rows, flag overdue, pin top 3 to watch this week |

## 3. Red lines

- **Never write "watch / TBD"**: format is `date + yes/no-verifiable check`.
- **Never fabricate user results**: unanswered = `due-unreturned`.
- **Never delete or silently edit old rows**: changing date/condition = new row (`B-05 revises B-02`).
- **Radar is not a second ledger**: verdicts live in `retrospective-card.md`; radar only tracks due/asked/answered.
