# My Way

**Social-Science Inquiry + Bowtie Engineering for AI Coding Agents.**

A lean, cross-harness agent skill for **fixing bugs**, **building new features**, and **launching new products** without blind spots, silent guessing, or overengineering.

```text
  INQUIRY (New Features & Products)                   ENGINEERING & RELEASE (Every Change)
  ---------------------------------                   ------------------------------------
  Act I:  Rupture                                     UPSTREAM VEINS            PIVOT             DOWNSTREAM VEINS
          Question de départ -> Bounded Salvo         UI / Mobile / Forms   \                   / DB, migrations, backfill
          -> Problématique (the lens)                 v1, v2, legacy APIs    \                 /  Caches, read models, search
  Act II: Construction                                Imports, webhooks       ==> [ MINIMAL ] =>  Reports, PDF, Excel, widgets
          Falsifiable Hypotheses + Criteria           Crons, queues, auth    /      PIVOT      \  Templates, i18n, mobile
          -> Option C -> Kill Criteria                Backfills, flags      /                   \ Billing, compliance, rollback
  Act III: Verification & Calibration                                      <=== VERIFY BOTH ===>
          Cheapest Test / TDD -> Deviations -> Dated Prediction & Review
```

Most AI coding failures come from two opposite traps:
1. **When fixing or modifying code:** tunnel vision. The agent edits the requested lines cleanly while missing one hop backward (a sibling route, legacy payload, or backfilled row) or two hops forward (a stale cache, static import template, report export, or billing rule).
2. **When building new features or products:** premature certainty. The agent skips straight from a vague idea to architecture and code, or fans out unbounded "deep research" without a clear question, falsifiable hypothesis, or kill criteria.

**My Way** joins both halves into one compact, `agentskills.io`-compliant workflow:
- **Social-science inquiry** (adapted from Raymond Quivy and Luc Van Campenhoudt's *Manuel de recherche en sciences sociales*) and **clear-thinking decision mechanics** govern *what* to build and *why*.
- **Bowtie (junction) engineering** and **bidirectional verification** govern *how* to build, trace side effects, test, and release it cleanly.

---

## Three Work Modes (No One-Size-Fits-All Ceremony)

| Mode | When to Use | What Runs |
|---|---|---|
| **Mode A: Fix / Change** | Bug fixes, targeted refactors, surgical edits | Bowtie Map (upstream/downstream) -> Research Radar -> Minimal Pivot + TDD -> Bidirectional Verification (`bowtie-scan.sh`) -> 3-Heading Delivery Report |
| **Mode B: New Feature** | Adding a capability to an existing product | *Question de départ* -> Bounded Exploration Salvo -> *Problématique* & Falsifiable Hypothesis -> Reversibility & Criteria-Before-Options -> Bowtie Map -> Minimal Build + TDD -> Bidirectional & Release Check -> Calibration |
| **Mode C: New Product / Release** | 0-to-1 products, greenfield modules, major launches | Full 3-Act Social-Science Inquiry (Rupture / Construction / Verification) -> Option C (Kill the Binary) -> Base-Rate Confidence, Cheapest Dated Test & Kill Criteria -> Release Bowtie (flags, rollback, observability, support) -> Post-Release Calibration |

Every mode also scales ceremony across **Quick**, **Standard**, and **Project** tracks so small tasks never suffer enterprise bureaucracy.

---

## Why My Way Exists

My Way synthesises four distinct traditions into one small, runnable repository (see [REFERENCES.md](REFERENCES.md) for exact attributions):

1. **Social-Science Research & Clear-Thinking Mechanics:** Quivy & Van Campenhoudt's three acts (*rupture*, *construction*, *verification*), bounded reading salvos, strict epistemic labels (`verified` / `claim` / `unknown`), Bezos's reversibility gate, criteria before options, killing binary choices (Option C), Kahneman & Lovallo's base-rate calibration, and Annie Duke's pre-committed kill criteria.
2. **Bowtie (Junction) Impact Thinking:** Treating every code change or product launch as a junction where dozens of incoming veins converge and dozens of outgoing veins branch out, verified in both directions against the real diff.
3. **[obra/superpowers](https://github.com/obra/superpowers):** Iron Laws, root-cause tracing, failing proof first, 3-strikes architectural stop gate, anti-rationalisation tables, and fresh verification evidence before completion claims.
4. **[Uber Engineering's Agent Skills Architecture](https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/):** 3-stage progressive loading (`SKILL.md` under 250 lines, detailed references loaded on demand), spec-first authoring (`spec.md`), deterministic Skill Linter, Code Mode diff scripts, trajectory evals with ablation, additive repo overlays, and self-reported friction logs (`papercuts.md`).

---

## Comparison at a Glance

| Dimension | `obra/superpowers` | Uber Skills Platform | **My Way** |
|---|---|---|---|
| **Scope** | Engineering SDLC (15 skills) | Enterprise marketplace (5,000+ skills) | **Fixes + New Features + 0-to-1 Products & Releases** |
| **Discovery & product rigour** | Conversational brainstorming | Spec + author review | **Quivy 3-Act Inquiry** (*question de départ*, salvos, falsifiable hypotheses, epistemic tags) |
| **Decision quality** | Approach options | Trajectory evals | **Reversibility gate, criteria before options, Option C, kill criteria, calibration** |
| **Side-effect prevention** | Root-cause backward tracing | Ablations + papercuts | **Upstream + Downstream Bowtie** + Code Mode diff scanner |
| **Footprint** | 15 modular skills | Platform + CLI + OTel | **1 core `SKILL.md`** (~200 lines) + 4 on-demand references + 3 tiny scripts |
| **Team customisation** | Edit or fork skills | 6 additive config layers | **Private `overlays/` + `.my-way-veins.conf`** without forking core |

---

## 60-Second Install

Clone once, then run the cross-agent installer (dry-run by default):

```bash
git clone https://github.com/ezapmar/my-way.git ~/projects/my-way
bash ~/projects/my-way/scripts/install.sh          # preview symlinks
bash ~/projects/my-way/scripts/install.sh --apply  # install symlinks
```

By default, `install.sh` creates symlinks for:
- `~/.claude/skills/my-way` (Claude Code)
- `~/.agents/skills/my-way` (Codex, Cursor, OpenCode, cross-runtime standard)
- `~/.gemini/config/skills/my-way` (Gemini / Antigravity)

Link into a specific repository as well:

```bash
bash ~/projects/my-way/scripts/install.sh --repo /path/to/your-repo --apply
```

### Everyday Usage

- **Bug fix or refactor:** `/my-way Fix the timeout on invoice export` (triggers Mode A: Bowtie Map -> TDD -> Bidirectional Verification).
- **New feature:** `/my-way Design and build scheduled CSV exports` (triggers Mode B: *Question de départ* -> Salvo -> Hypothesis & Criteria -> Bowtie Map -> Build & Calibrate).
- **New product or launch:** `/my-way Evaluate and scope a standalone audit portal` (triggers Mode C: full 3-Act Inquiry -> Cheapest Dated Test & Kill Criteria -> Release Bowtie).
- **Manual Code Mode diff scan:** Run `bash ~/.agents/skills/my-way/scripts/bowtie-scan.sh` (or pass a base ref such as `origin/main`) inside any git repository.

---

## Customising for Your Team or Repo

Keep internal company rules, compliance checklists, and past PR learnings **private** in your own repository while keeping `my-way` generic and clean:

1. **Additive Overlay:** Copy [overlays/example-saas-overlay.md](overlays/example-saas-overlay.md) into your private repository. See [overlays/README.md](overlays/README.md).
2. **Custom Diff Scanner Veins:** Add an optional `.my-way-veins.conf` file in your repo root (`LABEL|REGEX|CHECK_GUIDANCE`) and `scripts/bowtie-scan.sh` loads it automatically alongside the built-in veins:

```text
DOWNSTREAM: Ledger & Payouts|(ledger|payout|settlement|invoice)|Verify idempotency keys, rounding rules, and reconciliation jobs.
```

---

## Built-In Quality Loop

- **Skill Linter (`scripts/lint-skill.py`):** Checks `SKILL.md` size (<300 lines, <20 KB), frontmatter triggers and non-triggers, numbered step objectives and verification gates, concrete Error Recovery entries, zero bundled `.mcp.json`, zero hardcoded machine paths, and zero broken local references. Pass `--strict-style` to enforce dash and British English checks as well.
- **Trajectory Evals & Ablation (`evals/scenarios.md`):** 10 scenarios across Fix, Feature, Product/Release, and Review/Ship traps graded on trajectory rather than prose, plus a word-ablation protocol to prune redundant rules as models improve.
- **Papercuts Log (`papercuts.md`):** Log missed veins, product hypothesis deviations, or agent friction as one row, then fold recurring lessons into your overlay, scanner config, or eval suite.

---

## Repository Layout

```text
my-way/
├── SKILL.md                             # Core workflow router (<220 lines)
├── spec.md                              # Durable intent and behavioural contract
├── REFERENCES.md                        # Intellectual, idea, and technical attributions
├── papercuts.md                         # Friction, missed-vein, and deviation log
├── references/
│   ├── social-science-inquiry.md        # Quivy 3-Act Inquiry, Question de départ, Salvos, Epistemic Hygiene, Deepening
│   ├── decision-and-release.md          # Reversibility, Criteria-Before-Options, Option C, Kill Criteria, Release Bowtie, Calibration
│   ├── bowtie-veins.md                  # Upstream & Downstream Vein Catalogue + Bidirectional Verification
│   └── research-radar.md                # [RESEARCH REQUIRED] / [DECISION REQUIRED] triggers + depth ladder
├── overlays/
│   ├── README.md                        # Additive private overlay guide
│   └── example-saas-overlay.md          # Generic SaaS / multi-tenant example overlay
├── evals/
│   └── scenarios.md                     # 10 trajectory eval scenarios (Fix, Feature, Product/Release) + ablation protocol
├── scripts/
│   ├── bowtie-scan.sh                   # Code Mode deterministic diff scanner (+ .my-way-veins.conf support)
│   ├── lint-skill.py                    # Deterministic Skill Workshop linter
│   └── install.sh                       # Cross-agent symlink installer
└── .github/workflows/lint.yml           # Automated CI gate for every push and PR
```

---

## Licence

Released under the [MIT Licence](LICENSE).
