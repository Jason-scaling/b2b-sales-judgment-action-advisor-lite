# B2B Sales Judgment & Action Advisor Skill (Lite)

An on-call B2B sales advisor packaged as a standard `SKILL.md` skill: paste a client quote, chat log, meeting notes or a rough summary, and get a **fact-grounded competitive judgment plus a concrete next move** laid out on a **one-page action sheet** — then iterate on real buyer feedback round by round until **close or walk-away**.

> **Lite edition**: complete method chain, templates, experience tables and verification scripts, with **23 high-frequency reference cards**. The full 54-dimension knowledge base (108 card files) belongs to the paid complete edition and is not included here.

## Why a one-pager?

Most sales advice fails between "sounds smart" and "what do I actually do at 9:00 tomorrow morning". Every round here lands on **one printable A4 page**:

- **Read** — what game this is (and what evidence is second-hand)
- **1 Snapshot** — who you've met, who you haven't, what proof is missing
- **2 Judgment** — competing explanations, forks that separate them, least trusted line, what changes your mind
- **3 Strategy** — stance and effort, pivotal move, why the buyer helps, fallback
- **4 Action** — one-action goal line, key question, how to follow on Advance / Stall / Drop, pivot lines, boundaries, dated stop lines
- **5 Feedback** — 7 plain-language cells the advisor fills from your report-back (you never fill a form)

## What makes this edition strict

- **No fabricated buyer psychology or ROI proof**: unmentioned objections stay as check questions, never asserted motives; case numbers and ROI figures must come from real provided material.
- **Machine-checked, not self-graded**: `scripts/leak_check.sh` enforces word budgets (body ≤750 words, action block largest, do-part ≥58%), physical **1-page A4 PDF** via headless Chrome, single-action goal line, unique key question, money units (`$20k + $4k`, never `$20+$4`), walk-away confidence cap, and stop-date ordering.
- **Cross-round continuity**: `scripts/chain_check.py` checks round/date progression, `Revised` tag discipline, expired stop lines and `Gap to close` changes; four cross-stage switch types are explicitly defined.
- **Audit-only mode**: ask "can I send this page?" and it runs the checks and reports issues **without rewriting your page or inventing facts for you**.
- **Anti-leak output filter**: `scripts/out_check.py` blocks internal paths, rule IDs, gate/lock codes and internal jargon from external-facing outputs (run `--selftest` to verify the filter itself).
- **Territory & deposit guardrails**: for franchise territory locks, dealer quotas or project slot reservations — no free verbal locks, no "sign the lease first" traps; uses 5–7 day written pre-qualification with explicit expiry, negotiation-priority limits and refund terms.

## Install

### Claude Code / Codex / compatible skill loaders
Clone or copy this folder into your skills directory (the folder containing `SKILL.md` is the skill root):

```bash
git clone https://github.com/Jason-scaling/b2b-sales-judgment-action-advisor-lite.git
cd b2b-sales-judgment-action-advisor-lite
# place / symlink into your skills folder, e.g. ~/.claude/skills/b2b-sales-judgment-action-advisor
ln -s "$(pwd)" ~/.claude/skills/b2b-sales-judgment-action-advisor
```

### WorkBuddy
- Use this repo directly as a local skill folder in WorkBuddy (Skills → local folder / import zip), or upload the release zip in the Skill section.

## Quick start (prompts to try)

- **Cold start**: "My client says our $48k WMS quote is too high, rival quoted $38k and procurement wants our bottom number today. I'm still stuck with the warehouse manager — what do I do right now?"
- **With material**: paste a meeting transcript and ask for your next-round plan.
- **Feedback loop**: "I called procurement as planned. He said [exact words]. Update the sheet."
- **Audit only**: "Audit this one-pager — will it fit on one A4 page? Don't rewrite it."

## Repository layout

```
SKILL.md                  # Self-contained English workflow & hard rules (start here)
README.md                 # This file
LICENSE.md                # Personal-Use Source-Available license (free for own sales work; resale needs a license)
examples/
  sample-one-pager-en.html # Ready-to-open English sample (passes all layout gates)
  case1-*.md ...           # Chinese multi-round examples (reference)
scripts/
  leak_check.sh           # Layout + hard rules + leak check (python3 + headless Chrome)
  out_check.py            # External output filter (with --selftest)
  chain_check.py          # Cross-round continuity advisor
  new-case.sh             # Create 8-file deal archive from templates
rules/
  README.md               # E playbook table (16 rules) & J reading table (20 rules), all English
templates/                # All-English templates (skeleton, master rules, 8-file archive set, management sheets)
framework/                # Chinese original 5-layer framework texts + English index (README.md)
kb/                       # 23 Chinese quick-reference cards + English index (README.md)
```

**Note on `framework/` and `kb/`**: these two folders contain original **Chinese** reference texts (with English index files). The English workflow in `SKILL.md` is self-contained and does not require reading them. Paths referenced inside those Chinese cards reflect the original Chinese package — use `SKILL.md` and `templates/` in this repo as the authoritative paths.

## Requirements for scripts

- `python3` (standard library only) and POSIX `sh` / `bash`
- Google Chrome / Chromium installed for physical A4 page count check (`/Applications/Google Chrome.app/...` on macOS, or `chromium` / `google-chrome` in `PATH`). If Chrome is absent, page-count check is skipped with an explicit warning — verify manually.

## License & commercial use

Licensed under the **Personal-Use Source-Available License** (`LICENSE.md`): free for personal study, evaluation, and use in **your own day-to-day sales work** with attribution. **Selling or reselling, repackaging into paid products / paid SaaS / commercial training materials, uploading to other marketplaces, and use for training / fine-tuning / distilling commercial models require separate written permission.** For commercial licensing, feedback or questions, contact **2202042203@qq.com**.

(c) 2026 FDJ / Scaling. All rights reserved.

## Contact

- Email: 2202042203@qq.com
- Issues & feedback: open an issue on this GitHub repository.
