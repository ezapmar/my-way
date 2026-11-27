# Research and Decision Radar

Load in Step 2 whenever a task crosses an external boundary, touches regulated or billing logic, or leaves a product or data question open.

**Core rule:** Guessing silently is a defect. Stopping early with a crisp 4-line warning prevents hours of rework.

---

## When to Emit `[RESEARCH REQUIRED]`

Stop before designing or coding when ANY of these applies:
1. **External APIs, SDKs, or versioned tools:** Payload shapes, rate limits, auth rules, or breaking changes not yet verified in primary docs or code.
2. **Regulatory, legal, tax, privacy, or compliance rules:** Never write statutory thresholds, privacy notices, or billing tax rules from memory; read the primary source first.
3. **Production data shape or scale:** Row counts, null distributions, existing DB constraint names, or stale cache counts that local fixtures cannot reveal.
4. **Unfamiliar legacy modules or side-effect chains:** Grep shows callers, observers, jobs, or cross-repo consumers not yet read in full.
5. **Blocked external access:** If a primary page blocks automated fetch, report the block instead of inventing content from memory.

## When to Emit `[DECISION REQUIRED]`

Stop and present **Criteria + 2-3 Options (including Option C)** when ANY of these applies:
1. **Ambiguous product or UX behaviour** (e.g. step scoring vs linear interpolation; visibility rules).
2. **Retroactive data or score changes** (apply only to new records vs backfill with `--dry-run`).
3. **Cross-repo scope trade-off** (clean root-cause fix across 2 repos vs scoped single-repo workaround).
4. **Conflicting authority** (ticket description, comments, code, and user feedback disagree).
5. **Security or privilege boundary** (widening access, public endpoints, relaxing tenant scoping).

---

## Verifiability Check: On the Rails vs Off the Rails

Frontier models perform reliably when a machine can verify the answer, and fail silently when it cannot. Before looping autonomously, classify the work:
- **On the rails (machine-verifiable):** Unit tests, type checks, schema constraints, deterministic queries. Lock the failing check first, then let the agent iterate until green.
- **Off the rails (judgement or undocumented domain):** Visual taste, subjective UX, legacy behaviour with no tests, legal or compliance wording. Shorten the leash: pause early, check primary sources, and require human checkpoints before building.

---

## Research Depth Ladder (Match Effort to Risk)

| Level | When to Use | Action |
|---|---|---|
| **L1: Local Code Proof (2-5 min)** | Unclear internal caller, middleware, or schema | Grep and read the real code, migration, or test. |
| **L2: Targeted Primary Check (5-15 min)** | Single external API, library quirk, or official rule | Read the primary source directly; tag finding `verified` with URL and date. |
| **L3: Structured Social-Science Inquiry** | High-stakes feature, new product, architecture, or vendor bet | Load `references/social-science-inquiry.md`: 1 *question de départ*, 1 bounded salvo (3-5 sources), *problématique*, falsifiable hypothesis table, epistemic tags (`verified` / `claim` / `unknown`), and deviation analysis. |
