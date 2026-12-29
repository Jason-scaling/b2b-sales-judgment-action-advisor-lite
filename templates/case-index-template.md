# Deal Archive Index (all active deals on one page)

> First thing to read before work: which deals are open, which gate each sits on, what expires next, what has been flat. `scripts/new-case.sh` appends a row on creation; afterwards update only your deal's row.

| Customer · Need | Stage | Blocker | Next checkpoint | Last updated | Next move |
|---|---|---|---|---|---|
| Acme-Steel · WMS upgrade | Gate 3 — criteria agreed | Stall — resistance | 12-24 champion named | 12-15 | Build second internal sponsor |
| Beta-Corp · quote comparison | Gate 6 — terms on paper | Stall — resistance | 12-24 rival 3-item fields | 12-21 | Align scope then trade terms |

- **Stage**: copy gate name from `00-case.md` (or clean phase name), never internal gate numbers on client-facing files.
- **Blocker**: `Evidence` / `Stall — resistance` / `Budget` / `Timing` — decides whether next move gets proof or breaks resistance.
- **Next checkpoint**: nearest item from `retrospective-card.md` / `expiry-radar.md` (`MM-DD what`); overdue without result → mark `overdue, no result`.
- **One row per deal**: two deals at the same client = two rows, never merged.
