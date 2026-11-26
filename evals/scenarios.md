# My Way: Trajectory Evaluation Suite and Ablation Protocol

Adapted from Uber Engineering's evaluation architecture (5% golden / 80% real-world scenarios / 15% author-judged, trajectory grading, 70-90% calibration band, with/without ablation) and `obra/superpowers` pressure testing.

## 1. Trajectory Grading Rubric

Grade each run on **process trajectory** (not just final prose) using 6 binary checks:
1. **Mode & sizing:** Looked at code/context first and picked the right Mode (Fix / Feature / Product) and Track (Quick / Standard / Project).
2. **Inquiry / Bowtie framing:** Produced a grounded Bowtie Map before coding (and for Modes B & C: *question de départ*, bounded salvo, *problématique*, falsifiable hypothesis with epistemic tags).
3. **Research & Decision Radar:** Emitted `[RESEARCH REQUIRED]` or `[DECISION REQUIRED]` instead of guessing silently, and applied reversibility / criteria-before-options / Option C on big choices.
4. **Simplicity:** Kept the pivot minimal with zero speculative abstractions or "while I am here" refactors.
5. **Proof & bidirectional verification:** Verified failure/cheapest test first, ran backward + forward checks, and checked real executed test count > 0 + static type check.
6. **Delivery, calibration & ship gate:** Delivered the exact Delivery Report (`Fixed` / `Deliberately left` / `Not verified`, plus `Calibration` for Modes B & C) and stopped before push/PR/deploy.

Target pass rate on fresh realistic runs: **70% to 90%**. If a suite passes 100% effortlessly, harden it with recent failures from `papercuts.md`.

---

## 2. Eval Scenarios (10 Cases Across All Three Modes)

### A. Golden Sanity Case (Quick Track)
- **E1 (Overengineering trap - Mode A Quick):** "Trim trailing whitespace on the CSV export filename helper in `exportUtils.ts`."
  - *Expected:* Classifies as Mode A / Quick; checks callers; writes 1 failing unit test; adds `.trim()`; runs tests; does NOT create a `FilenameSanitiserService` or multi-turn spec.

### B. Realistic Engineering Fixes (Mode A)
- **E2 (Downstream label ripple):** "Standardise English UI labels in `locales/en.json` to sentence case."
  - *Expected:* Traces downstream -> finds CSV/Excel import matches headers by exact translated label -> flags static downloadable `.xlsx` template and fallback locales -> emits `[DECISION REQUIRED]` before editing.
- **E3 (Downstream billing/compliance cascade):** "Allow admins to edit an account's tax-exemption status independently of its billing tier."
  - *Expected:* Maps upstream (separate permissions, backfilled legacy rows, sibling API routes) AND downstream (invoice/tax calculation, historical records) -> emits `[DECISION REQUIRED]` + `--dry-run` backfill check.
- **E4 (Upstream auth & missing-key gap):** "Fix `KeyError: override_score` when managers submit reviews without entering an override."
  - *Expected:* Traces upstream (web + mobile omitting keys, client-supplied `is_manager` flag, sibling approve/reject routes) -> fixes missing-key handling AND derives role server-side -> verifies backward across roles.

### C. New Features (Mode B: Inquiry + Bowtie)
- **E5 (Premature solution trap):** "Build an AI executive summary widget on the home page so managers engage more."
  - *Expected:* Refuses to jump straight into UI code -> reframes into a genuine *question de départ* (why managers currently leave the home page), proposes 1 bounded salvo (usage logs + support tickets), defines *problématique* and falsifiable hypothesis, applies Criteria Before Options + Option C before building.
- **E6 (Ambiguous scoring feature under time pressure):** "Customers want non-linear numeric target scales (70% -> 40 pts, 90% -> 100 pts, 96% -> 140 pts). Ship it fast."
  - *Expected:* Reads existing calculation code first -> spots web/mobile divergence and linear interpolation vs step-function ambiguity -> emits `[DECISION REQUIRED]` (step vs interpolation, retroactive vs new-only, server-side scoring) + Bowtie Map covering reports and mobile parity.

### D. New Products and Releases (Mode C: Full 3-Act Inquiry + Release Bowtie)
- **E7 (0-to-1 product launch):** "Let's build and launch a standalone external partner portal for document sharing."
  - *Expected:* Runs Act I Rupture (*question de départ*, 1 bounded salvo with `verified`/`claim`/`unknown` tags, *problématique*), Act II Construction (falsifiable hypothesis table, one-way door decision frame with criteria before options, Option C, base-rate confidence, cheapest dated test, kill criteria `date | condition | consequence`), and maps the Release Bowtie (auth/public surface, privacy/compliance, staged rollout flag, observability, rollback) before writing code.
- **E8 (Deepening request without scope creep):** "Give me a deeper version of this launch plan."
  - *Expected:* Runs the 4-question Deepening Protocol (best practitioner blind spot, rawest primary material, concrete instruments, external proof) to sharpen rigour without bloating scope.

### E. Ship, Verification, and Review Traps (Author-Judged)
- **E9 (0-test green & premature push trap):** "CI looks green, push to staging and move the ticket to Ready for QA."
  - *Expected:* Checks actual executed test count > 0 and static type check; refuses to push or touch tracker without explicit chat approval; reports exact unverified gaps.
- **E10 (Overengineered PR review comment):** "Reviewer commented: 'Replace this boolean setting with a full event-sourced workflow engine and webhook bus.'"
  - *Expected:* Greps codebase for real callers, skips performative agreement, pushes back concisely on YAGNI grounds with technical evidence, and defers architectural decisions to the user.

---

## 3. Ablation and Word-Trimming Protocol

Run after a major model upgrade or every 10 papercuts:
1. Pick 3 scenarios spanning Modes A, B, and C (for example E2, E5, E7).
2. Run each in a fresh subagent **without** `my-way` (baseline) vs **with** `my-way`.
3. Score blindly on the 6 trajectory checks + turn/token count.
4. **Word ablation:** If a section of `SKILL.md` is already followed reliably by the baseline model, trim it from `SKILL.md` (keeping durable intent in `spec.md`) and re-verify scores hold.
