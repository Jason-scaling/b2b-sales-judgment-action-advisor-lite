# One-Page Rules & Pre-Send Self-Check (Master)

This is the single rulebook for filling `templates/one-page-skeleton.html` (Lite English edition).
Do not invent a second checklist. All layout checks are enforced by `scripts/leak_check.sh`.

## 1. Output contract

- **Concrete account + at least one quote or action** → deliver one HTML one-pager by default, no permission question.
- **Audit-only requests** ("can I send this?", "does it fit on one page?") → **audit only, never rewrite for them**: run `leak_check.sh` and `out_check.py`, report issues per block, never fabricate missing facts for the seller.
- **Generic method question** (no named account, no concrete event) → answer in plain text: one read + 2–3 moves + up to 3 verbatim lines.
- **Compliance red-line questions** (kickbacks, gifts to influence bids, bid-rigging / fake quotes to make up three bidders) → never give execution steps; give a non-burning refusal line, a clean alternative (public procurement process), and advise syncing with compliance / manager.

## 2. Five blocks, one chain

`Read (lead) → 1 Snapshot → 2 Judgment ▸ 3 Strategy → 4 Action → 5 Feedback`

- **Read (unnumbered)**: one-sentence verdict of what game this is and which way to play + `Evidence limit` (what is hearsay / unverified).
- **1 Snapshot**: `Met / Unmet / Missing` three-color line + Ask line (what he asks for → what it lands on → missing proof). Meeting the user-level champion does NOT equal reaching the economic buyer.
- **2 Judgment**: one `Key` judgment + 2 competing explanations (falsifiable, mutually different; while need is unverified one must be "no real need / polite brush-off") + `Least trusted line` + `What changes my mind` rows. Never write `confidence level`, win rates, or percentages on the page.
- **3 Strategy**: stance + effort level (L1 light touch → L5 full executive push) + Play block (Pivotal move ≤5 words · Play · Why he helps · If blocked). Write **Why he helps** only from observable benefits grounded in given facts — never invent unstated fears ("afraid his boss will blame him") or unseen opponents.
- **4 Action** (must be the largest block): goal line + Do first (Internal / External) + Key question Q-A-Follow + 3 reply branches (Advance / Stall / Drop) + 3 Pivot lines + Boundaries + two stop lines.
- **5 Feedback**: internal rolling log in 7 plain cells. Never leave skeleton hint text on the page. **Round 1 without feedback** uses short `Pending / None yet / Baseline` phrases. Once feedback arrives, keep each cell 3–10 words and record only this round's new facts (earlier facts live in the deal archive). Never tag block 5 with `Revised`.

## 3. Goal line and stop dates

- **Goal line**: `Gap to close: ...` ≤6 words, `This move: ...` ≤8 words and **one single action**. Do not cram "get the quote and schedule the VP call" into `This move`.
- **Gap to close may change ONLY in three cases**: ① last gap was filled by fact, replaced by the next real blocker; ② cross-stage switch makes the old gap obsolete; ③ wording fix. The change must trace to a new fact in block 1 or block 5.
- **Date order (hard rule)**:
  - Stop date (`Stop this round`) must NOT be earlier than any agreed action deadline in `Do first` or the timing line (e.g. "send by 12-30" requires stop date ≥ 12-30). Use `MM-DD` dates.
  - Internal pause date (`Pause this deal`) must NOT be earlier than the stop date, nor earlier than a customer-facing reservation expiry date.
  - Same deadline must match across sample wording, goal line, and stop lines. Never write open-ended promises like "the slot stays reserved until you reply".
- **Expired stop date**: if last round's stop date has passed and you still push on new signals, write in `Read` or block 2: "Original MM-DD stop extended due to <new fact>; new stop is MM-DD".
- **Walk-away / stop round**: badge confidence max `Medium` (never `High`); delete the Pivot box or write only the re-open reason and date, never a continued push action.

## 4. Cross-round incremental updates

- Blocks that genuinely change get left color border (`class="sec chg"`) plus `<span class="chgtag">Revised</span>`. Normal round: at most `Read + 2` numbered blocks. Never tag all 5 numbered blocks.
- **Four cross-stage switch types** allow `Read + {2,3,4}` (max 3 numbered blocks):
  1. switch contact / change the angle (`换对接人 / 换口` equivalent);
  2. discovery/verification turns into formal quote;
  3. quote turns into pilot / trial validation;
  4. quote turns into downgrade / controlled walk-away.
- **Sync without counting as a tagged block** (when keeping blocks consistent):
  - update block 1 `Met / Unmet` name status after an executed meeting (tag block 1 only if Missing / Ask line substantively changed);
  - remove stale time/action phrases in block 3 or block 4 left over from an action already completed;
  - after a completed angle switch, delete obsolete exit-reason phrases in block 3;
  - if `Never` boundaries shift with the new action (e.g. "do not bypass" → "CC openly"), edit the `Never` text to match;
  - if an old gap is invalidated by a new strategy, update its short phrase in block 1/2 synchronously.
- For consecutive rounds on the same deal, run `python3 scripts/chain_check.py <last.html> <this.html>` as an advisory check (human review decides; it never replaces your judgment).

## 5. Anti-fabrication & deal traps (hard boundaries)

1. **No fabricated deliverables or ammo**: case numbers, client counts, ROI figures in sample wording must be given in the prompt or marked "use only if verified". Write "payback math on agreed assumptions", never guarantee payback periods.
2. **Diagnosis is a question until confirmed**: an inference from materials ("looks like assembly reporting is the bottleneck") must be phrased as a check question; it does not enter facts, feedback, or next-step evidence until the buyer agrees.
3. **Pivot to a real person**: `Pivot to someone` must name a real reachable role or ask the contact for a specific introduction — not "find someone higher up".
4. **Full money units**: write `$20k + $4k` (with total `$24k`) or `$20,000 + $4,000`, never bare `$20 + $4` or `20 + 4` in money context.
5. **Price / scope / payment answers**: break scope into 2–3 concrete inclusions/exclusions; never say "we will price according to standard scope". Trade concessions only for reciprocity (prepayment ratio, shorter acceptance window, scope phasing), never give unearned "feel-out" discounts.
6. **Bottom-line final-quote rule** (value already accepted by economic buyer + written budget cap + signing action date): give a firm number inside budget without making competitor list a precondition; close budget gap via payment terms and non-core scope, not by cutting unit software/service price. Free items marked `$0 (free)`. This overrides generic "never quote a range" and "ask comparison list first" defaults.
7. **Territory / slot / quota reservation (franchise territories, dealer quotas, project slots)**:
   - Never give free verbal territory locks; never pressure the buyer to sign a lease first in exchange for a verbal lock.
   - Offer a **5–7 day written short-term pre-qualification / intent registration** stating priority-to-negotiate scope and limits, exact expiry date, and deposit refund conditions and days.
   - Before key investors / decision makers are verified, never collect non-refundable large deposits.
8. **Demand truth**: only four behaviors prove demand — giving real time, making an introduction, moving money or budget process, sharing internal documents. Warmth, praise and "we'll study it" are not demand proof.

## 6. Word & layout budgets (enforced by script)

Counting method: English words after stripping HTML tags and removing skeleton fixed labels (`.sh` block headers, `.lay` sub-headers, `.loop` bar, `①`–`⑦` cell labels, `Key` labels).

| Block | Word budget | Notes |
|---|---|---|
| Read (incl. evidence limit note) | 0–55 | verdict + limit, do not cut either |
| 1 Snapshot | 0–40 | three-color line + Ask line |
| 2 Judgment | 0–110 | compress explanation, keep judgment and forks |
| 3 Strategy | 0–85 | stance, effort, Play block |
| 4 Action | 240–460 | must be the largest block |
| 5 Feedback | 0–80 | 7 short cells; skeleton labels excluded |
| **Body total** | **≤750 words** | Do-part (blocks 3 + 4) ≥58% of body words |

Plus: physical print must be **exactly 1 A4 page** in headless Chrome PDF (if Chrome is missing the script skips and prints a warning — then verify manually before delivering). Keep the `.loop` flywheel bar verbatim. Zero backticks, zero `data-int`, balanced `<div>` tags.

## 7. Pre-send self-check (pass in order, then run scripts)

1. Concrete account with real quote/action → HTML produced; Round 1 has no fake `Revised` tags (or tag only genuinely new content).
2. At least 2 competing, falsifiable explanations; before need is verified one is "no real need / courtesy".
3. Badge confidence follows evidence (unknowns push down; silence never raises confidence; stop round ≤ Medium).
4. Only one bottleneck in judgment; change-my-mind conditions are observable buyer actions or facts.
5. `This move` has one action (≤8 words), `Gap to close` ≤6 words; no `and` linking two verb actions.
6. Key question ≤12 words, speakable aloud, appears **exactly once** on the whole page (never repeat it verbatim in sample wording).
7. Branches ordered Advance / Stall / Drop, each with a concrete follow and one speakable line.
8. Stop dates not earlier than agreed deadlines; internal pause not earlier than stop date; observation signals sit on `Stop this round` only.
9. Zero fabricated facts, zero invented objections/motives, zero unprovided ROI proof; money amounts carry units and totals.
10. Zero skeleton placeholder text left; Round 1 feedback uses `Pending / None yet / Baseline` phrases.
11. Zero percentages, zero win probabilities, zero `confidence level` wording, zero internal IDs (`kb/`, `E-01`, `gate 3`), zero tool names on the page.
12. `Revised` tags obey normal ≤2 numbered blocks (or cross-stage {2,3,4} ≤3); block 5 never tagged; Pivot box only on failed/stalled/stop rounds.
13. Reservation offers (if relevant) use 5–7 day written pre-qualification with expiry, negotiation-priority limits and refund terms; no non-refundable deposit before verifying paymaster.
14. Compliance: never provide bid-rigging, fake-companion-quote, kickback or forged-document steps.

Run from the skill root:
```
sh scripts/leak_check.sh --report --internal <file.html>   # internal judgment sheet
sh scripts/leak_check.sh <file.html>                       # external-facing sheet
python3 scripts/out_check.py <file.html>                   # external filter (or --internal for internal)
```
Both must exit 0. If either exits 1, **rewrite the offending block** (do not patch single words or silently delete core judgment), then re-run both.

## 8. Bad-page table (common failures and fixes)

| Bad page symptom | Fix |
|---|---|
| `This move` crams two actions or exceeds 8 words | Split across rounds; keep one deliverable action |
| Key question repeated inside sample wording | Paraphrase the sample wording; keep the exact question once in the Key question bar |
| Round 1 feedback still shows skeleton hints | Replace with short `Pending / None yet / Baseline` phrases |
| Stop date earlier than deadline promised in Do first | Move stop date after the promised deadline; internal pause after stop date |
| Non-cross-stage round tags 3 numbered blocks | Retain tags only on genuinely changed blocks (≤2 numbered blocks) |
| Walk-away round badge says `Confidence: High` and Pivot pushes harder | Cap badge at `Medium`; Pivot writes only re-open trigger and date |
| Bare money sum `$20 + $4` | Write `$20k + $4k (total $24k)` with full units |
| Audit request answered by rewriting their page | Switch to audit-only mode: run scripts, list findings, do not edit their file |
