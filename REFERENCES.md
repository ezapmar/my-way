# References

Three kinds of attribution, stating exactly what was taken from each source and where it lives in this repository.

---

## 1. Social-Science Research & Epistemic Hygiene

**Raymond Quivy and Luc Van Campenhoudt, *Manuel de recherche en sciences sociales* (1995).** Paris: Dunod.
- **What was taken:** The three acts of inquiry (*rupture*, *construction*, *verification*), the seven-step arc adapted for product and engineering work, the three tests of a *question de départ* (clarity, feasibility, pertinence), bounded exploration salvos to prevent *insatiable reading* (*gloutonnerie livresque*), naming the *problématique* (analytical lens) before drafting hypotheses, falsifiable hypotheses stating what would refute them, and interpreting deviations between expected and observed results.
- **Where:** `SKILL.md` (Step 1), `references/social-science-inquiry.md`, `evals/scenarios.md` (E5-E8).

**Douglas G. Altman and J. Martin Bland, "Absence of evidence is not evidence of absence" (1995).** *BMJ*, 311(7003), 485.
- **What was taken:** Strict separation of `verified`, `claim`, and `unknown` findings, quarantining `unknown` lines so they are never used as support, and stating plainly when evidence is missing.
- **Where:** `SKILL.md` (Iron Law 3), `references/social-science-inquiry.md`, `references/research-radar.md`.

---

## 2. Clear-Thinking Decisions, Bets, and Calibration

**Jeff Bezos, 2015 Letter to Shareholders (2016).** Amazon.com, Inc.
- **What was taken:** The reversibility gate separating Type 1 one-way doors (slow, full decision frame) from Type 2 two-way doors (reversible, 3-line note, decide today).
- **Where:** `SKILL.md` (Step 2), `references/decision-and-release.md`.

**Daniel Kahneman and Dan Lovallo, "Timid choices and bold forecasts: A cognitive perspective on risk taking" (1993).** *Management Science*, 39(1), 17-31; popularised as outside-view base-rate forecasting in **Philip E. Tetlock and Dan Gardner, *Superforecasting* (2015)**.
- **What was taken:** Refusing gut-feel confidence numbers that do not start from a reference class and rough base rate before adjusting for specifics.
- **Where:** `references/decision-and-release.md`, `SKILL.md` (Step 1 & Step 6).

**Howard Marks, *The Most Important Thing* (2011).** Columbia Business School Publishing.
- **What was taken:** Second-order thinking ("what happens because of what happens") applied to both decision options and downstream bowtie ripples.
- **Where:** `references/decision-and-release.md`, `references/bowtie-veins.md`.

**Annie Duke, *Thinking in Bets* (2018) and *Quit: The Power of Knowing When to Walk Away* (2022).** Portfolio.
- **What was taken:** Separating decision quality from outcome luck, pre-mortems ("12 months on, it failed: why?"), dated predictions for calibration, and pre-committed **Kill Criteria** (`date | condition | consequence`) decided before entering the heat of execution.
- **Where:** `references/decision-and-release.md`, `SKILL.md` (Step 2 & Step 6).

**Arnaldo Camuffo, Alfonso Gambardella, Danilo Messinese, Elena Novelli, Emilio Paolucci, and Chiara Spina, "A scientific approach to entrepreneurial decision-making: Large-scale replication and extension" (2024).** *Strategic Management Journal*, 45(6), 1209-1237.
- **What was taken:** Treating new product and feature bets as scientific theories paired with the **cheapest dated test** that can terminate or trigger a focused pivot before committing full engineering capacity.
- **Where:** `references/decision-and-release.md`, `SKILL.md` (Step 4).

**Daniel C. Dennett, *Intuition Pumps and Other Tools for Thinking* (2013).** W. W. Norton.
- **What was taken:** Writing down what would change your mind and steel-manning the opposing view before evidence arrives so goalposts do not move after the fact.
- **Where:** `references/social-science-inquiry.md`, `references/decision-and-release.md`.

---

## 3. Agentic Engineering Discipline & Skill Operations

**Jesse Vincent, `obra/superpowers` (v7.0.2, 2026).** [github.com/obra/superpowers](https://github.com/obra/superpowers).
- **What was taken:** Iron Laws, Look-Before-You-Ask triage, root-cause backward tracing, failing proof first (TDD), the 3-strikes architectural stop gate, decision-not-transcript plans with `## Review Focus`, positive output contracts, anti-rationalisation tables, skeptical code-review reception, and fresh verification evidence before completion claims.
- **Where:** `SKILL.md` (Iron Laws, Steps 0, 3, 4, 5, 6, Red Flags), `evals/scenarios.md`.

**Uber Engineering (Andrew Mager, Jason Varbedian, and Uday Kiran Medisetty), "How Uber Evals 1 Million Agent Skill Invocations a Month" (24 November 2026).** [uber.com/us/en/blog/optimizing-ubers-agent-skills](https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/).
- **What was taken:** 3-stage progressive loading (`SKILL.md` concise, references loaded on demand), spec-first authoring (`spec.md`) for word ablation as models improve, deterministic Skill Workshop linting (numbered steps, single objective + verification, concrete Error Recovery table, no bundled `.mcp.json`), **Code Mode** deterministic scripts over verbose prompt loops, additive layered configuration (`overlays/`), the 5% / 80% / 15% trajectory eval mix with 70-90% calibration band and with/without ablation, and the `papercuts.md` self-reporting loop.
- **Where:** `spec.md`, `papercuts.md`, `overlays/`, `evals/scenarios.md`, `scripts/lint-skill.py`, `scripts/bowtie-scan.sh`, `scripts/install.sh`.

**Andrej Karpathy, "Sequoia Ascent 2026 summary" (30 April 2026) and community `karpathy-skills` coding guidelines.** [karpathy.bearblog.dev/sequoia-ascent-2026](https://karpathy.bearblog.dev/sequoia-ascent-2026/).
- **What was taken:** Surgical diff hygiene (match existing style, never touch adjacent lines, clean up only orphans your own edits created, trace every changed line back to the task), the jagged-intelligence verifiability check (loop autonomously on machine-verifiable rails; tighten human checkpoints off the rails), the native-vs-wrapper and reward-loop checks for AI products, and the rule against outsourcing human understanding.
- **Where:** `SKILL.md` (Steps 3 & 6), `references/research-radar.md`, `references/decision-and-release.md`.

**Agent Skills Open Specification.** [agentskills.io](https://agentskills.io).
- **What was taken:** Portable `SKILL.md` YAML frontmatter + directory packaging (`references/`, `scripts/`) across Claude Code, Codex, Cursor, OpenCode, and Gemini/Antigravity.
- **Where:** Repository root layout, `SKILL.md`, `scripts/install.sh`.

---

## 4. What Is Original Here

- **The Bowtie (Junction) Model + Bidirectional Verification:** Framing every bug fix, feature, and product release as a central pivot where incoming veins converge and outgoing veins branch out, paired with explicit backward (`Entry -> Pivot`) and forward (`Pivot -> Exit`) verification passes and a configurable diff scanner.
- **The Mode Fusion (Fix / Feature / Product-Release):** Unifying social-science discovery (Quivy) and decision hygiene (`criteria before options`, `kill criteria`, `calibration`) with strict engineering verification (`TDD`, `Bowtie`, `Code Mode`) inside a single sub-220-line skill.
- **The Mandatory Research & Decision Radar:** Hard stop blocks (`[RESEARCH REQUIRED]` and `[DECISION REQUIRED]`) with blast-radius statements so coding agents stop guessing across unverified boundaries.
- **The 4-Question Deepening Protocol:** Increasing analytical depth without expanding scope when higher rigour is requested.
