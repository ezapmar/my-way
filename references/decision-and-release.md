# Clear-Thinking Decisions, Product Releases, and Calibration

Load this file on **Mode B (New Feature)** and **Mode C (New Product / Release)** during Step 2 (Decision Radar), Step 5 (Release Readiness), and Step 6 (Calibration).

---

## 1. Decision Gates (Before Committing Engineering Capacity)

Forms and order of operations prevent bad product bets better than cleverness. Run these gates in order:

### Gate 1: Reversibility Check (Two-Way vs One-Way Door)
Ask first: *"What does undoing this decision cost?"*
- **Two-way door (reversible):** UI copy, internal flag-gated experiment, easily droppable endpoint, small pricing or UX trial. Write a **3-line note** and decide today. Do not waste a week deliberating reversible calls.
- **One-way door (hard or costly to reverse):** Public API contract, core database schema, pricing model, billing/compliance rule, vendor lock-in, external launch promise. Run Gates 2 to 5 in full.

### Gate 2: Criteria Before Options
Write 3 to 5 concrete **Decision Criteria** *before* listing options. Once you have a favourite option, criteria silently bend to justify it. Setting criteria first forces the favourite to pass a test it did not write.

### Gate 3: Kill the Binary (Force Option C)
Two options are usually one option and its absence ("build X vs do nothing"). Always force an **Option C** (for example: a narrower wedge, reusing an existing flow with one additive field, a manual concierge test, or eliminating the underlying constraint).

For every option, state:
- **Pros and cons**
- **Second-order effects:** Not only "what happens", but *"what happens because of what happens?"* (operational load, support tickets, downstream migrations, mobile parity, precedent set).
- **For AI-powered features or products (2 extra checks):** (1) Are we building a thin wrapper around a model quirk, or using what models are genuinely native at? (2) What concrete, verifiable feedback loop proves the output is right?

### Gate 4: Base-Rate Confidence, Bias Check, and Pre-Mortem
- **Name the bias (`default_risk`):** State which bias threatens this call most right now: `ego`, `emotion`, `social`, `inertia`, or `none`.
- **Base rate before confidence:** Refuse a gut-feel confidence percentage. Name a **reference class** (e.g. *"past self-serve workflow launches in this product"*) and its rough base rate, then adjust for specifics and state why. *A confidence without a base rate is a mood.*
- **Pre-mortem (2 lines):** *"Twelve months from now, this launch failed. What was the most likely cause?"*

### Gate 5: Cheapest Dated Test and Kill Criteria
Before committing full engineering effort to an unvalidated product bet:
- **Cheapest dated test:** Name the lowest-cost experiment that can prove the hypothesis wrong, with an exact date and stop signal.
- **Kill Criteria (decide before you are in the moment):**
  ```text
  YYYY-MM-DD | <measurable condition> | <concrete consequence: stop, roll back, or pivot>
  ```
- **One dated next action:** End the decision with `"On YYYY-MM-DD, [owner] will [action]."` If that sentence cannot be written, the decision is not made.

---

## 2. The Product & Release Bowtie (Mode B & Mode C)

New products and features do not only touch code; they sit at a **product-and-operations junction**. Map both sides before launching:

| Side | Release Veins to Verify |
|---|---|
| **Upstream (How users and data enter)** | Discovery and onboarding flow; permissions, plans, and seat/entitlement gates; feature flag / kill switch (default off until verified); initial empty states and migration/seed path for existing accounts; API rate limits, validation, and backward compatibility. |
| **Pivot (Smallest Real Release)** | Narrowest end-to-end slice that delivers real user value without dead-end stubs; clean loading, empty, error, and filled states; accessible UI matching design system tokens. |
| **Downstream (What happens after launch)** | Telemetry and error monitoring (how will you notice silent failures in the first 24 hours?); database migration safety (`NOT VALID` + `VALIDATE`, `lock_timeout`, reversible `down()`, zero-downtime deploy order); billing, privacy, and compliance notices; documentation, release notes, and support/CS enablement; rollback runbook tested before go-live. |

### Staged Rollout Ladder (Default for Non-Trivial Releases)
1. **Dark / Internal:** Behind feature flag, verified in staging with realistic data (not only toy seeds).
2. **Pilot Cohort:** Internal tenant + 3 to 5 real accounts for a bounded window (e.g. 1 week) with explicit monitoring.
3. **General Availability:** Remove pilot restriction only after pilot metrics and error logs pass; schedule flag cleanup so stale flags do not rot.

---

## 3. Post-Release Calibration (Step 6 Close-Out)

Shipping is not the end of the loop. On every Mode B and Mode C launch, append a 4-line calibration block to your Delivery Report or decision log:

```markdown
- **Prediction:** [One falsifiable statement about adoption, error rate, or user behaviour]
- **Confidence:** [X% based on reference class Y]
- **Review date:** YYYY-MM-DD
- **Kill / pivot trigger:** [Condition that triggers rollback or redesign]
```

When the review date arrives, grade the **decision process** separately from luck:
- Record what actually happened next to what you predicted.
- Log any surprised assumption or missed release vein in `papercuts.md` so future builds compound.
