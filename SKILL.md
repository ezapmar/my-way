---
name: my-way
description: "Use when fixing bugs, building features, designing new products, or preparing releases with an AI coding agent, and before committing, opening a PR, or claiming work is complete. Do not use for pure factual Q&A, casual chat, or single-line typo edits with zero code or label impact."
---

# My Way: Social-Science Inquiry + Bowtie Engineering

A lean, evidence-driven workflow for **fixing systems**, **shipping features**, and **launching new products** without blind spots, silent assumptions, or overengineering.

Every piece of work combines two engines:
- **Social-Science Inquiry & Clear Decisions** (for discovery, features, and new products): break from assumptions (*rupture*), define a genuine *question de départ*, explore in bounded salvos, name the lens (*problématique*), state falsifiable hypotheses, set criteria before options, and lock kill criteria before building.
- **Bowtie (Junction) Engineering** (for every code change and release): place the work at the centre of a bowtie, map incoming veins backward, map outgoing veins forward, build the smallest clean pivot, and verify both directions with fresh evidence.

## Iron Laws

1. **Question and map before building.** Never write code before framing the problem (Pivot + Bowtie Map for fixes; *question de départ* + falsifiable hypothesis + Bowtie Map for new features and products).
2. **Warn before guessing.** Never silently assume across an unverified boundary (external docs, legacy routes, product rules, compliance, or production data). Emit `[RESEARCH REQUIRED]` or `[DECISION REQUIRED]` and stop.
3. **Label evidence honestly.** Separate `verified` facts (with source), `claim` statements, and `unknown` gaps. Absence of evidence is not evidence.
4. **Smallest viable pivot.** Solve the real problem with minimal code and zero speculative abstractions. No "while I am here" refactors.
5. **Failing proof first.** For bugs and behaviour changes, watch a test or reproduction fail on the old code before implementing the fix.
6. **Fresh evidence before claims.** Never claim "done", "fixed", or "passes" without running the real verification command in this session and reading both exit code and executed test count.
7. **Human gate on external actions.** Never push, open a PR, deploy, update issue trackers, or send external messages without explicit approval in chat.

---

## Step 0: Look First, Pick Mode and Size

**Objective:** Inspect existing code, tests, docs, and repo overlays before asking questions, then choose the lightest mode and track that fit.

1. Read relevant module code, tests, docs, and any local repo overlay (check `.claude/skills/my-way-overlay.md`, `.my-way-overlay.md`, or `CLAUDE.md` / `AGENTS.md` in the repo root or parent workspace; see `overlays/README.md`).
2. Select the **Work Mode**:
   - **Mode A (Fix / Change):** Bug fix, refactor, or targeted edit on an existing system.
   - **Mode B (New Feature):** New capability inside an existing product. Load `references/social-science-inquiry.md` and `references/decision-and-release.md`.
   - **Mode C (New Product / Release):** 0-to-1 product, greenfield module, or high-stakes launch. Load `references/social-science-inquiry.md`, `references/decision-and-release.md`, and `references/bowtie-veins.md`.
3. Select the **Ceremony Track**:
   - **Quick:** Single file, zero cross-module fan-out, reversible, clear intent. Run compact Steps 1, 4, 5, 6.
   - **Standard:** Contained bug fix or feature touching 1+ upstream or downstream veins. Run Steps 1 to 6 in full.
   - **Project:** New product, schema/migration, multi-module or multi-repo change, auth/security, or billing/compliance touch. Run Steps 1 to 6 with a written decision spec, a `## Review Focus` (top 5 implied failure modes), and a fresh-context review before shipping.

**Verify before proceeding:** State Mode, Track, and exact files inspected in 2 to 3 lines.

---

## Step 1: Frame the Inquiry and Map the Bowtie

**Objective:** Break from hidden assumptions and map all incoming and outgoing veins before touching implementation.

- **For Mode B (New Feature) and Mode C (New Product / Release) first run Inquiry (Act I & II):**
  1. Write one **Opening Question (*question de départ*)** passing 3 tests: **clear** (terms defined), **feasible** (answerable with real access), and **genuine** (does not smuggle the solution into the question).
  2. Run at most one **bounded exploration salvo** (3 to 5 sources or 2 to 4 distinct angles) and pause to synthesise. Rewrite the opening question if the salvo challenges it.
  3. State the one-sentence **Lens (*problématique*)** and a **Falsifiable Hypothesis Table** (`Hypothesis | Expected observation | What would refute it | Base-rate confidence %`), labelling every fact `verified`, `claim`, or `unknown`.
- **For ALL modes (A, B, C), produce this exact Bowtie Map before coding:**

```markdown
### Bowtie Map
- **Pivot:** [Exact root cause, feature core, or product wedge in 1-2 sentences]
- **Smallest viable change / release:** [Minimum real version; what we will NOT build]
- **Upstream veins (incoming):**
  1. [Entry point: UI / Mobile / Onboarding / API v1 & v2 / Legacy route / Import / Webhook / Cron / Backfill / Auth / Flag] -> [Assumption or risk]
- **Downstream veins (outgoing):**
  1. [Consumer: DB & migrations / Cache & indexes / Reports, PDF & Excel / Templates / Widgets / Mobile / Notifications / i18n / Billing & compliance / Rollback & monitoring / Docs] -> [Expected ripple]
- **Out of scope (explicit):** [Adjacent items deliberately untouched]
```

**Verify before proceeding:** Every vein cites a real file path, grep result, or labelled source. For bugs, state a single falsifiable root-cause hypothesis and reproduce the failure first.

---

## Step 2: Research and Decision Radar

**Objective:** Surface unknowns and lock sound decisions before building.

Load `references/research-radar.md` when crossing an external boundary, regulatory rule, or product ambiguity. If ANY trigger holds, emit this block and STOP until resolved:

```markdown
### [RESEARCH REQUIRED] or [DECISION REQUIRED]
- **Trigger:** [Unverified API/regulator doc | Ambiguous product rule | Unchecked prod data | Billing/compliance/security | Conflicting specs]
- **What is unknown:** [Exact gap not verifiable from local code]
- **Blast radius if guessed wrong:** [Specific upstream or downstream vein]
- **Next step / Options:** [Criteria first, 2-3 options including a non-binary Option C, recommended pick first]
```

For Mode B and Mode C choices, apply `references/decision-and-release.md`:
- **Reversibility gate:** Two-way door -> 3 lines, decide today. One-way door -> full frame.
- **Criteria before options** and **Option C (kill the binary)**.
- **Cheapest dated test** and **Kill Criteria** (`date | condition | consequence`) for new products or risky launches.

For minor reversible implementation details with a clear spec, do not stall: record `Ruling: [choice] | why: [reason] | cost if wrong: [low]`.

**Verify before proceeding:** Zero unacknowledged `[RESEARCH REQUIRED]` or `[DECISION REQUIRED]` blocks remain open.

---

## Step 3: Simplicity and Depth Gate

**Objective:** Eliminate overengineering while ensuring genuine depth where stakes require it.

Apply four filters:
1. **Mirror, do not duplicate:** Reuse or mirror existing module Policies, Services, Resources, and constants instead of copying logic.
2. **Simplify before abstracting:** No new base classes, factories, config layers, or toggles unless 2+ real call sites or an explicit release gate require them.
3. **Surgical diff and dead-code boundary:** Keep refactors separate from bug fixes. Match existing code style and never reformat untouched adjacent lines. Remove only orphans *your* edits created (unused imports or variables); if you spot pre-existing dead code nearby, note it under `Deliberately left` and do not delete it. Every changed line in `git diff` must trace directly to the pivot or a mapped Bowtie vein.
4. **3-Strikes Architectural Gate:** If 2 fix attempts fail and you reach for fix #3, STOP immediately and re-examine the bowtie and architecture with the user.

When the user asks for a "deeper" version (or on Mode C launches), run the 4-question **Deepening Check** in `references/social-science-inquiry.md` (increase depth, never scope).

**Verify before proceeding:** Confirm the build plan touches only files tied to the pivot or its mapped veins.

---

## Step 4: Build and Prove (TDD / Cheapest Test)

**Objective:** Prove failure or validate the core assumption before building out the full solution.

1. For code changes: write the smallest automated test (or reproducible script) capturing the bug or target behaviour, run it on unchanged code, and observe it fail for the expected reason.
2. For Mode C product bets with unvalidated risk: run the **cheapest dated test** first before committing to full infrastructure.
3. Implement the minimal pivot and directly coupled veins.
4. Re-run the new test plus the relevant broader test suite (not only the single file touched).

**Verify before proceeding:** Record the exact test command, pre-fix failure result, and post-fix passing test count.

---

## Step 5: Bidirectional Verification and Release Check

**Objective:** Verify every incoming and outgoing vein on the actual git diff before declaring readiness.

1. Run the deterministic Code Mode scanner on the working diff:
   ```bash
   bash scripts/bowtie-scan.sh
   ```
   *(Run via your installed path such as `bash ~/.agents/skills/my-way/scripts/bowtie-scan.sh`, optionally passing a base ref like `origin/main`.)*
2. **Backward pass (Entry -> Pivot):** Verify every mapped upstream vein: all branches (create/update, admin/user, web/mobile), sibling/legacy auth & validation gates, missing key vs explicit `null`, and legacy/backfilled row edits.
3. **Forward pass (Pivot -> Exit):** Verify every mapped downstream vein: cache invalidation/version bumps, label/enum sync with CSV/Excel imports & templates & locales, exports/PDFs/widgets/mobile parity, notifications, and billing/compliance chains.
4. **Fresh tooling checks:** Run the repo's real linter, static type checker (such as `tsc --noEmit`, mypy, or Pint), and test suite. Confirm actual executed test count > 0.
5. **Release readiness (Mode B & C) and Overlay check:** Verify feature flag/kill switch, rollback path, observability, empty/loading/error states, migration safety (`references/decision-and-release.md`), and any repo overlay checklist.

**Verify before proceeding:** Every mapped vein is verified with fresh output or explicitly listed under `Not verified`.

---

## Step 6: Delivery Report, Calibration, and Ship Gate

**Objective:** Report facts concisely, attach calibration for features/products, and wait for human approval before external actions.

Deliver this exact closing report (never substitute "all done"):

```markdown
### Delivery Report
- **Fixed / Implemented:** [Concrete bullets with file paths and fresh evidence: command + executed test count]
- **Deliberately left (why):** [Out-of-scope veins, deferred minor items, or rulings made]
- **Not verified:** [Local-only proof, missing staging/prod DB, or unrun checks]
- **Calibration (Mode B & C only):** [Hypothesis vs observed deviation | Falsifiable post-release prediction, base-rate confidence %, review date, kill criterion]
```

Never hand over a diff the human owner cannot audit quickly: if the change cannot be explained clearly in 3 lines inside the Delivery Report, simplify the pivot before shipping.

On later code reviews: read completely, verify technically against the codebase (no performative praise), check YAGNI, and fix one item at a time with fresh tests.

Log any friction, missed vein, or surprising deviation as one row in `papercuts.md`.

---

## Rationalisation Red Flags

| Thought | Reality |
|---|---|
| "This bug is tiny, skip mapping veins" | Small label edits can break import column matching. Run at least Quick Step 1. |
| "Let me fan out 8 research agents first" | Unbounded reading without a *question de départ* creates noise. Run 1 bounded salvo after writing the question. |
| "I already know the right feature to build" | That is an untested belief. State the falsifiable hypothesis and what would refute it (Step 1). |
| "I am fairly sure how that API or rule works" | Fairly sure is unverified. Emit `[RESEARCH REQUIRED]` or read the primary source. |
| "Let me add a clean abstraction while I am here" | Unrequested abstraction widens blast radius. Delete it (Step 3). |
| "Tests exited 0, we are green" | Exit 0 can run 0 tests. Read the executed test count (Step 5). |
| "Fix #1 and #2 failed, one more quick patch" | 3rd attempt = architectural problem. Stop and escalate (Step 3). |
| "User approved the plan, so I can push and open the PR" | Plan approval is not push approval. Wait for explicit chat approval (Iron Law 7). |

---

## Error Recovery

| Failure mode | Concrete recovery action |
|---|---|
| Test command exits 0 with 0 tests executed | Inspect filter flags, runner config, or container wrapper; re-run and confirm executed test count > 0 before claiming pass. |
| `bowtie-scan.sh` flags an unmapped vein | Return to Step 1, add the discovered vein to the Bowtie Map, inspect its consumers, and re-run Step 5 checks before reporting. |
| Exploration salvo contradicts the original question | Do not defend the old framing. Rewrite the *question de départ* and *problématique* explicitly before continuing. |
| Fix fails twice in a row | Trigger the 3-Strikes Gate: stop editing, record what failed and which vein assumption broke, and present options to the user. |
| External doc or regulator page blocks fetch | Do not write from memory. Emit `[RESEARCH REQUIRED]`, note the access block, and verify via browser or primary document. |
| Missing prod data or staging access blocks verification | List the exact gap under `Not verified`, provide a ready-to-run `--dry-run` script or read-only query, and do not mark QA-ready. |
| Review comment conflicts with codebase reality or YAGNI | Grep actual callers and tests, reply with concise technical evidence without defensiveness, and defer architectural calls to the user. |
