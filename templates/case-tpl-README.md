# Deal Archive Protocol

**One deal = one folder. This is the memory of the advisor.** Without it, every round restarts from zero and degrades into fancy note-taking.

## How to create

One command from the repo root:

```sh
sh scripts/new-case.sh "Acme-Steel" "2027-maintenance-WMS"
```

Copies the 8 `case-tpl-*` templates into `cases/Acme-Steel/2027-maintenance-WMS/` (actual files have no `case-tpl-` prefix) and fills title, customer, need and date in `00-case.md` (never overwrites an existing folder). Default root is `~/sales-cases` or `FDJ_CASES_DIR` or the 3rd argument.

```
<cases_root>/Acme-Steel/2027-maintenance-WMS/
├── 00-case.md                 # Deal card: stage, key people, current judgment, next move (update every round)
├── 01-evidence.md             # Evidence ledger (append only)
├── 02-judgment.md             # Judgment log (append only)
├── 03-action-card.md          # Action cards (newest first, C-xx) + post-contact feedback
├── 04-retro.md                # Retrospectives (append only)
├── 05-rules.md                # Deal-specific rules (optional)
├── 06-people-promises.md      # Person pages + profile cards + promise ledger (P-xx with checkpoints)
├── 07-delivery-payment.md     # Post-signature: contract, milestones, payments, risks, renewal leads
└── _local/                    # Raw materials (local ONLY — never commit or upload)
```

- Folder names use code names, not real client names. Multiple deals at one client get separate folders. Account-level background can sit in `<Customer>/_account.md`.

## ID conventions

| Type | Format | Example |
|---|---|---|
| Evidence | `E-xx` | `E-08` |
| Hypothesis | `H-xx` | `H-02` |
| Judgment | `#xx` (full) · `L-xx` (light) | `Judgment #03`, `L-01` |
| Action card | `C-xx` | `C-01` |
| Retro | `RV-xx` | `RV-01` |
| Rule | `R-xx` (watching / candidate / confirmed) | `R-01` |
| Promise | `P-xx` (pending / kept / broken / changed) | `P-01` |

IDs run continuously within a deal, never reused or reset. Cross-deal references use full path (`Acme-Steel/2027-maintenance-WMS/E-08`).

## Four write disciplines

1. **Append only, never delete.** Wrong judgment? Add a new version noting "flip #01 → #02 because...".
2. **Verbatim stays verbatim.** Exact quotes live in quote column; summaries go in other columns.
3. **Every conclusion links an evidence ID; keep Fact / Interpretation / Unknown in separate columns.** Inferences are tagged `inference`; missing info = `unknown`.
4. **Only touch the right files**: new fact → `01-evidence.md`; new judgment → `02-judgment.md`; new card → `03-action-card.md`; retro → `04-retro.md`; promise / profile → `06-people-promises.md`; post-signing → `07-delivery-payment.md`; summary cover → `00-case.md`.

## Anonymization (important — especially before sharing)

| Raw info | Placeholder |
|---|---|
| Client organization | Client A / Acme Group |
| Person name | Dir. Wang, Engineer Li (surname + role) |
| Amount | [amount] or range ("six-figure") |
| Project / need name | Project X / field ticket system |
| Our product name | Our solution / Product X |

**Never commit `_local/` recordings, screenshots, or unredacted meeting notes to GitHub.**

## AI usage convention

- **Read order**: `00-case.md` → `06-people-promises.md` (promises due? profiles) → latest of `02-judgment.md` → latest card & feedback in `03-action-card.md` → search `01-evidence.md` if needed. **Any checkpoint due ≤ today with blank result: ask for outcome first.**
- **Write**: append only; never edit history; show changes before writing; on missing material write `unknown`, never complete a plausible story.
