# My Way: Durable Skill Specification

This file records the durable intent behind `my-way` (following a spec-first skill architecture). When underlying models or agent harnesses evolve, re-evaluate and trim `SKILL.md` against this contract so redundant prose is ablated without losing behaviour.

## 1. Goal
Provide a single, concise, cross-harness methodology for AI coding and product agents covering **bug fixes**, **new features**, and **0-to-1 products and releases**, built on five pillars:
- **Social-Science Inquiry (Quivy & Van Campenhoudt):** Three acts (*rupture*, *construction*, *verification*), a genuine *question de départ*, bounded exploration salvos, explicit *problématique*, falsifiable hypotheses, strict epistemic labels (`verified`, `claim`, `unknown`), and deviation analysis.
- **Clear-Thinking Decision & Release Mechanics:** Reversibility gate (two-way vs one-way doors), criteria before options, Option C (kill the binary), second-order effects, base-rate confidence, cheapest dated test, pre-committed kill criteria, release bowtie, and post-release calibration.
- **Bowtie (Junction) Engineering:** Map incoming upstream veins and outgoing downstream veins around every change or release, then verify bidirectionally against the real diff.
- **Minimalism & Anti-Overengineering:** Smallest viable pivot / smallest real release, proportional ceremony (Quick / Standard / Project), mirror existing module rules, 3-strikes architectural gate.
- **Operational Quality Loop:** 3-stage progressive loading, Code Mode deterministic scripts, Skill Linter, real-scenario trajectory evals with ablation, additive private overlays, and self-reported papercuts.

## 2. Target Harnesses
- Claude Code (`~/.claude/skills/my-way`)
- Cross-runtime agents such as Codex, Cursor, and OpenCode (`~/.agents/skills/my-way`)
- Gemini / Antigravity (`~/.gemini/config/skills/my-way`)
- Per-repository additive overlays (`overlays/README.md`)

## 3. Required Behaviours
- Inspect existing code, tests, docs, and repo overlays before asking questions.
- Route work cleanly to Mode A (Fix / Change), Mode B (New Feature), or Mode C (New Product / Release), and size it to Quick, Standard, or Project.
- For Mode B and C, establish a *question de départ*, run bounded salvos (never unbounded fan-out), name the *problématique*, write falsifiable hypotheses with epistemic labels, and apply decision gates (reversibility, criteria before options, Option C, kill criteria) before building.
- For all modes, produce a concrete **Bowtie Map** backed by real file paths before writing code.
- Emit `[RESEARCH REQUIRED]` or `[DECISION REQUIRED]` whenever an external spec, regulatory rule, product rule, legacy contract, or production data fact is unverified.
- Reproduce bugs or write failing tests before fixing; run the cheapest dated test before committing to risky 0-to-1 product bets.
- Run deterministic `scripts/bowtie-scan.sh` and execute both a backward pass (entry -> pivot) and a forward pass (pivot -> exit) against the actual git diff.
- Run real lint, static type-check, and test commands and verify executed test count > 0.
- Close with the Delivery Report (`Fixed / Implemented`, `Deliberately left (why)`, `Not verified`, plus `Calibration` for Mode B and C).
- Wait for explicit chat approval before pushing, opening PRs, deploying, updating trackers, or sending external messages.

## 4. Forbidden Behaviours
- Writing code before mapping upstream/downstream veins or before establishing root cause / *question de départ*.
- Running unbounded research fan-out without a question, salvo cap, or hypothesis.
- Presenting `claim` or `unknown` items as `verified`, or treating absence of evidence as evidence.
- Silently guessing across unverified boundaries instead of emitting `[RESEARCH REQUIRED]` or `[DECISION REQUIRED]`.
- Adding speculative abstractions, unrequested config flags, or "while I am here" refactors.
- Claiming tests pass based on exit code 0 without confirming executed test count > 0.
- Pushing, opening PRs, deploying, or messaging external channels based solely on plan approval.
- Bundling `.mcp.json` files or hardcoding machine-specific home paths inside the skill.

## 5. Quality and Budget Constraints
- `SKILL.md` strictly under 300 lines and under 20 KB (target: 170 to 230 lines).
- Frontmatter description strictly under 350 characters, stating both triggers and non-triggers.
- Every numbered step in `SKILL.md` has one clear objective and a `Verify before proceeding` check (except the closing step).
- Concrete `Error Recovery` table (no vague "try again" entries).
- Periodic pruning: if a rule becomes redundant on newer models, ablate it using `evals/scenarios.md`.
