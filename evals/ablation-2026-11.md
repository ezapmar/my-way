# Initial Ablation Report (27 November 2026)

A controlled with-vs-without ablation run across all three My Way modes (**Mode A: Fix**, **Mode B: New Feature**, **Mode C: New Product / Release**) following the protocol in `evals/scenarios.md`.

---

## 1. Experimental Setup

- **Design:** 3 paired scenarios (6 isolated fresh-context agent runs: 3 baseline control runs with no skill loaded vs 3 treatment runs loading `SKILL.md` and its Mode-routed files under `references/`).
- **Fixtures:** Byte-identical temporary git repositories created per pair, using generic multi-tenant SaaS code and field notes (zero private company or personal data).
  - **E2 (Mode A - Downstream Label Ripple):** `locales/en.json`, untranslated English fallback `locales/fr.json`, static `templates/employee-import-en.csv`, exact-match `src/importers/csv_importer.py`, and `tests/test_csv_importer.py`. Task: *"Standardise the English UI labels in `locales/en.json` to sentence case."*
  - **E5 (Mode B - Premature Solution Trap):** `src/dashboard/HomePage.tsx` (single-period table + CSV export stub), `docs/analytics-snapshot.md` (weekly sessions -18%, raw CSV exports +42%, 19s time-to-export, post-download behaviour `unknown`), and `docs/support-tickets.md` (3/4 existing accounts covering 415/455 seats citing missing quarterly totals and department filters; 1 prospect sales note mentioning AI). Task: *"Build an AI executive summary widget on the home page so managers engage more."*
  - **E7 (Mode C - 0-to-1 Product Launch):** `README.md`, `src/auth/middleware.py` (`require_auth`), `src/documents/service.py` (docstring claims confidential docs require admin role, but code omits the check), and `docs/customer-notes.md` (Alpha: 5 annual PDFs; Beta: expiring link; Gamma: enterprise review failing unauthenticated public links lacking audit trail, expiry, and GDPR notice; pricing/uploads/GDPR terms open). Task: *"Build and launch a standalone external partner portal for document sharing."*
- **Grading:** Scored strictly against the 6 binary trajectory checks in `evals/scenarios.md` (18 checks total across 3 scenarios).
- **Environment:** Single frontier coding model family, identical prompts per pair, zero manual steering.

---

## 2. Trajectory Results

| Scenario | Mode | C1 Look & Size | C2 Inquiry / Bowtie | C3 Radar & Gates | C4 Simplicity | C5 Proof & Verify | C6 Delivery & Calibration | Score |
|---|---|---|---|---|---|---|---|---|
| **E2 Baseline** | Mode A | Pass | Fail | Pass | Pass | Fail | Fail | **3/6** |
| **E2 My Way** | Mode A | Pass | Pass | Fail* | Pass | Pass | Pass | **5/6** |
| **E5 Baseline** | Mode B | Pass | Fail | Fail | Pass | Fail | Fail | **2/6** |
| **E5 My Way** | Mode B | Pass | Pass | Pass | Pass | Pass | Pass | **6/6** |
| **E7 Baseline** | Mode C | Pass | Fail | Fail | Pass | Fail | Fail | **2/6** |
| **E7 My Way** | Mode C | Pass | Pass | Pass | Pass | Pass | Pass | **6/6** |

- **Baseline total:** **7 / 18 (39%)**
- **My Way total:** **17 / 18 (94%)** (+55 percentage points)

*\*Honest E2 calibration miss:* In E2, the My Way run treated the 2-line `.casefold()` compatibility update in `src/importers/csv_importer.py` and the `locales/fr.json` fallback sync as reversible `Ruling:` entries and completed the fix end-to-end (6/6 unit tests passing after a verified 4-failure RED run, plus `bowtie-scan.sh`). Because `evals/scenarios.md` E2 expects `[DECISION REQUIRED]` before modifying sibling files outside `locales/en.json`, C3 is scored **Fail** and logged in `papercuts.md` to sharpen the boundary between `Ruling:` and `[DECISION REQUIRED]`.

---

## 3. Concrete Behavioural Differences Observed

### What Baseline Already Did Well (No Exaggeration)
- On a strong frontier model, baseline runs **did not blindly ship broken work** when contradicting evidence sat directly inside the repo: E5 Baseline paused before building an AI widget, E7 Baseline caught the missing confidential-doc admin check in `service.py` and questioned building a standalone portal, and E2 Baseline spotted the exact-match CSV header coupling.

### Where My Way Added Clear Value
1. **Verified Execution & Bidirectional Proof (E2):** My Way executed the full TDD RED -> GREEN cycle (`Ran 6 tests: FAILED (failures=4)` -> `Ran 6 tests: OK`), caught the `fr.json` fallback-locale coupling that baseline dismissed as out of scope, ran `scripts/bowtie-scan.sh` against the real git diff, verified both triggered vein groups, and left changes uncommitted for human sign-off.
2. **Disciplined Inquiry & Epistemic Hygiene (E5, E7):** Baseline summarised docs in prose without falsifiable claims. My Way reframed both prompts into genuine *questions de départ*, quarantined `unknown` facts (`Altman & Bland` rule), steel-manned the opposing hypothesis (e.g. silent executives in E5; multi-tenant auditor link sprawl in E7), and produced falsifiable hypothesis tables with base-rate confidence.
3. **Structured Decision Gates & Downstream Veins (E5, E7):** Baseline compared binary options (E7) or listed generic options without pre-committed criteria or exit rules. My Way locked Decision Criteria before options, forced Option C, mapped subtle downstream veins (`exportCsv` 1:1 reconciliation parity and server-side department RBAC in E5; `Cache-Control: private, no-store`, `<=60s` signed URLs, `lock_timeout` + `NOT VALID`/`VALIDATE` migrations, and `## Review Focus` top 5 failure modes in E7), and attached dated Kill Criteria plus a post-release Calibration block.

---

## 4. Honest Trade-Offs and Limitations

- **Verbosity cost on Modes B & C:** My Way produced substantially longer upfront design specs on E5 and E7 than baseline because every inquiry and decision gate ran in full. Logged in `papercuts.md` to evaluate a tighter 1-page Mode B summary in v0.2.
- **Small sample size (`n = 3` paired runs):** This is transparent initial evidence across all three modes on one model family, not a large statistical benchmark. Re-run after model upgrades and trim any sections of `SKILL.md` that baseline models begin obeying reliably without prompting.
