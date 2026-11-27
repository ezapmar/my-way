# My Way: Papercuts and Missed-Vein Log

A lightweight feedback loop inspired by Uber Engineering's `log-papercut` practice. Whenever an agent hits friction while executing `my-way`, or a human code review or QA pass catches something `my-way` failed to stop, append a single row below.

## Resolution Loop
1. **Log:** Record what was attempted, which bowtie layer failed (Upstream, Pivot, Downstream, or Ship), and concrete evidence (PR, commit, ticket, or `path:line`).
2. **Triage:** Review entries weekly or after 5 new rows.
3. **Fix or Retire:** Either update `references/`, `scripts/bowtie-scan.sh`, your private overlay, or `evals/scenarios.md` (adding a matching eval case), OR retire an obsolete rule that newer models no longer violate.

## Log

| Date | Source (PR / Issue / Session) | Failure Layer | What Happened | Proposed Fix / Status |
|---|---|---|---|---|
| 2026-11-26 | Example: v0.1 bootstrap | Downstream | Renamed UI labels in locale file without noticing CSV/Excel import matched column headers by exact translated string | Added label/import header sync check to `references/bowtie-veins.md`, `scripts/bowtie-scan.sh`, and `evals/scenarios.md` (E2) |
| 2026-11-27 | Ablation run E2 (`evals/ablation-2026-11.md`) | Decision Radar | Agent used `Ruling:` to edit coupled sibling files (`csv_importer.py`, `fr.json`) instead of pausing with `[DECISION REQUIRED]` when the prompt only named `en.json` | Clarify in v0.2 when cross-file scope expansion is a reversible `Ruling:` vs a hard `[DECISION REQUIRED]` stop (Open) |
| 2026-11-27 | Ablation runs E5 & E7 (`evals/ablation-2026-11.md`) | Ergonomics / Verbosity | Mode B and Mode C runs followed every gate thoroughly, but full inquiry + 5-gate specs produced long outputs | Track real team feedback over 5-10 sessions; consider a tighter 1-page Mode B brief in v0.2 if teams find it verbose (Open) |
