# People & Promises (Person Pages + Promise Ledger)

> Judgment unit is the deal, but deals stall on **people** and **promised things**. Keep three things here: **facts / interpretation / unknowns per key person**, **every promise (who · what · by when)**, **one profile card per person (how they talk, how they decide, what they care about)**.
> Append only. Separate fact from interpretation. Use code names. Profile card status may be updated, but log every change in its change-record column — never delete old observations.

## 1. Person index

| Code name | Role | Dept / title | Stance | Last interaction | Open promises | Detail |
|---|---|---|---|---|---|---|
| Dir. Wang | driver / gatekeeper | Operations | neutral-cautious | 12-08 call | P-01 | Section 2 |

## 2. Person page · Dir. Wang

**Facts (said / did · quote + time + source + E-xx)**
- 12-08 call 20 min: "I still have to report this to my boss first" (E-14)
- Same call, asked budget / timeline / decision maker → "we'll get to that later" (E-15)

**Interpretation (inference, not fact · H-xx)**
- Leans gatekeeper; may not be willing to push for us internally (H-02, unverified)

**Unknown**
- His real weight with the boss; whether he personally believes in it; whom and when he reports to

**Personal ledger (zero-cost angles)**
- Cares about: <fewer mistakes / not put on the spot / visible results — only what you observed>
- Details to remember: <work-related interests or milestones they mentioned>
- Never touch: <taboos, internal factions, going around him>

**Profile card (observable quotes & actions only — never personality / character / ability labels)**

> Profiles grow from interaction, not first impressions: title and first-meeting vibe are hypotheses (put in `Interpretation` with H-xx above), not profile rows. Extract 2–4 items per transcript with quote + date; leave unused dimensions blank.

| Dimension | Observation (quote · date · E-xx) | Strength | How to use (change which step) | Change log |
|---|---|---|---|---|
| How they talk (terms / sentence length / channel / reply speed) | <what they call it; phone or email; instant or next day> | observation | <exact words, channel, length to use> | — |
| How they think (ask first / trust numbers or cases / fast or slow) | <first question they ask; persuaded by data or cases> | observation | <numbers first or case first> | — |
| Cares about / avoids | <"what do I tell leadership", "don't add work to my plate"> | observation | <hand-over-ready memo / labor-saving phrasing> | — |
| Org position | <what they can decide vs cannot; who above (long-term)> | observation | <who to see first; must ask "who else signs"> | — |
| Rhythm (when reachable / busy) | <slow Mondays, fast Wed afternoons; disappears at month-end> | observation | <when to send, which day to book> | — |
| Triggers / landmines | <dodges budget question; dislikes title X; hates bypassing> | observation | <what to avoid> | — |

- **Four strength tiers**: `observation` (1 quote / 1 act) → `pattern` (same direction ≥2 times or across ≥2 settings) → `anomaly` (one off-pattern act — **do not rewrite profile**, note once) → `revised` (2 anomalous acts in same direction → revise pattern and log `MM-DD changed A to B · evidence E-xx · attribution: person changed / I misread / tactic / contact swapped`).
- **Style ≠ current deal situation**: chronically brief replies = style (here). Normally cooperative, suddenly 3 weeks of short replies + no dates = situation changed → log in `01-evidence.md` / `02-judgment.md`, not as personality.
- Write "tends to", never "he is". One quote = one observation. Guesses ("insincere", "already chose rival") belong in `02-judgment.md` H-xx.
- **Profile changes only 3 things**: how to talk / what to ask / whom to approach first. **It never lowers evidence standards** for judging whether they trust or will move.
- No private-life records; write business-relevant details only if the person volunteered them. Mark `stale` after 30 days untouched; reset on role/person change.

**Recent interactions**

| Date | Format | What they said (E-xx) | What we promised | What they promised |
|---|---|---|---|---|
| 12-08 | call 20 min | "I'll report to my boss first" (E-14) | send one-pager by 12-10 (P-02) | report this week (P-01) |

## 3. Promise ledger (one per deal)

> Promise = **person + task + time**; "let's keep in touch" is not a promise. Log both buyer's and our own promises.

| ID | Date | Who (buyer / us) | Promise (person + task + time) | Checkpoint (by when, look at what) | Status | Evidence |
|---|---|---|---|---|---|---|
| P-01 | 12-08 | Dir. Wang | report to boss this week and give feedback | by 12-15: did he name report target / date | pending | E-14 |
| P-02 | 12-08 | us · Engineer Zhang | send one-pager by 12-10 | by 12-10: sent or not | pending | — |

**Four statuses**: `pending` / `kept` / `broken` / `changed` (revised when renegotiated).

- **Check this ledger first** at every contact / retro: broken promises go into `04-retro.md`; due unverified items go to `retrospective-card.md` and `expiry-radar.md`.
- 2 consecutive broken promises → discount this person's words; 2 consecutive flat rounds → trigger downgrade (`00-case.md`).
- Buyer promised and status left blank = nobody watching the checkpoint.
