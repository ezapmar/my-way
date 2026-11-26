# Example Additive Overlay: Multi-Tenant SaaS Repository

Copy this file into your private work repository (for example `.claude/skills/my-way-overlay.md` or reference it from your repo's `CLAUDE.md`) and replace placeholders with your team's real rules.

---

## 1. Bowtie Vein Overrides for This Repo

| Layer | Mandatory Repo-Specific Checks |
|---|---|
| **Upstream (Entry -> Pivot)** | Every endpoint enforces tenant scoping (`tenant_id`), auth middleware, and seat/plan gates. Check both v1 and v2 APIs plus generic upload/delete routes. Distinguish omitted JSON keys from explicit `null`. |
| **Pivot (Core Code)** | Queries paginate in SQL (never `get()` then filter in memory). Migrations use `NOT VALID` + `VALIDATE`, `lock_timeout`, and a working `down()`. UI components use the shared design system (no raw HTML equivalents) and cover loading, empty, error, and filled states. |
| **Downstream (Pivot -> Exit)** | Label edits stay synced with CSV/Excel import templates and every locale file. Changes to billing, tax, or statutory fields require written domain sign-off and a `--dry-run` backfill command before production rollout. |
| **Verify & Ship** | Run static type checking (`tsc --noEmit` / `mypy`) in addition to unit tests (test runners often skip full type checking). Verify executed test count > 0. Never push, open a PR, or transition tracker tickets without explicit approval in chat. |

---

## 2. Team Lessons From Past PR Reviews and QA

Add concrete, one-line lessons whenever a reviewer or QA catches a recurring defect:

- **[YYYY-MM-DD | PR #123]:** Renaming an English locale key broke exact-match CSV import headers; always grep import parsers and static templates before renaming labels.
- **[YYYY-MM-DD | PR #145]:** Feature branches merged only to `staging` were lost on branch reset; confirm a `main` PR exists before moving tickets to Done.
- **[YYYY-MM-DD | PR #160]:** Test command exited 0 while running 0 tests due to a filter typo; always inspect the executed test count in output.
