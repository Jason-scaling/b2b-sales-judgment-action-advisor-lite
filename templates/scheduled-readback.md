# Scheduled Read-back Prompts (serverless due reminders)

> Cloud products push "open a chat at 9:00 daily" via servers. This skill has no server — so combine **dated checkpoints + `expiry-radar.md` + a self-contained scheduled prompt**. Paste that prompt into any AI client that supports scheduled tasks; or trigger manually by saying "expiry radar".

## 1. Three ways to schedule

| Way | How | For whom |
|---|---|---|
| **A Built-in automation (recommended)** | Create a recurring task in WorkBuddy (or compatible client), weekdays 09:00, paste Prompt A verbatim into instructions, fill `<ABS_PATH_TO_SKILL>` and `<CASES_DIR>` | WorkBuddy / task-scheduled clients |
| **B Calendar reminder** | Calendar pops up → open client → paste Prompt A | Zero config |
| **C Manual one-liner** | Say "expiry radar" / "what checkpoints are due today" | Zero config |

## 2. Prompt A — Daily morning read-back (weekdays 09:00)

```
Run due-checkpoint read-back following <ABS_PATH_TO_SKILL>/SKILL.md.
Skill root: <ABS_PATH_TO_SKILL>. Deal archive root: <CASES_DIR> (default ~/sales-cases).

1. Read: <ABS_PATH_TO_SKILL>/templates/expiry-radar.md, retrospective-card.md (in skill templates/), and each active deal's 06-people-promises.md in the archive root.
2. Find checkpoints with "due date <= today" and status not "returned", sort ascending by due date. List at most 5, one line each:
   B-03 (12-15 · Acme-WMS): did Dir. Wang give report target / date? -> yes / no / which date?
   Ask only result; do not re-ask background.
3. After my reply:
   - Result given -> write into retrospective-card.md Actual result / Verdict (suggest for my confirmation: hit / miss / insufficient info) / Attribution / Calibration action; mark status "returned" in expiry-radar.md; update matching P-xx in 06-people-promises.md.
   - No result yet -> set status "due-unreturned"; do NOT change verdict.
   - 7 days overdue with still no result -> verdict "insufficient info", attribution "not tracked" (never count as hit or miss).
4. Append only; never edit historical rows. Verdict is a suggestion until I confirm.
5. If nothing is due: reply only "No checkpoints due today" and stop. No small talk, no upsell.
```

## 3. Prompt B — Monday review (Mondays 09:00, append after Prompt A)

```
6. Add a short weekly digest (<=10 lines):
   - New judgments last 7 days, returned, hits / misses / insufficient info counts (no percentages if <20 samples);
   - Attributions repeated >=2 times -> propose a candidate rule (condition + evidence, status: watching);
   - Next 7 days due -> pin top 3 to the top of expiry-radar.md;
   - Active deals missing "nearest checkpoint" in 00-case.md -> remind me to fill.
```

## 4. Hard rules to keep in any scheduled prompt

- Ask only due items (never future ones); max 5 at a time, ≤1 sentence each.
- **Never invent the user's results**: unanswered = `due-unreturned`.
- Append only; verdicts in retrospective card, radar only changes status.
- Nothing due → one-line exit. Never talk just to fill space.

## 5. Honest limits

- The **external timer** creates the trigger, not the skill itself: if the client is not running, nothing fires. Push notifications depend on client support.
