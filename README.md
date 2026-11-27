# my-way

[![Skill Lint and Script Checks](https://github.com/ezapmar/my-way/actions/workflows/lint.yml/badge.svg)](https://github.com/ezapmar/my-way/actions/workflows/lint.yml)

A small set of working rules for AI assistants (Claude Code, Codex, Cursor, Gemini, OpenCode). It makes the AI pause and think before building, check what connects to a change before and after it, and show real proof before calling work done.

- The core rules: [SKILL.md](SKILL.md)
- Thinking, decisions and checks: [references/](references/bowtie-veins.md)
- Does it actually help?: [evals/ablation-2026-11.md](evals/ablation-2026-11.md)
- Where the ideas came from: [REFERENCES.md](REFERENCES.md)

---

## Why it exists

AI assistants fail in two predictable ways:

1. **When fixing something, they get tunnel vision.** They change the exact spot you pointed at and quietly break something connected to it: a spreadsheet import, a monthly report, a permission rule, or a billing calculation.
2. **When starting something new, they rush to build.** You mention an idea and ten minutes later you have a big design or hundreds of lines of code, even though nobody checked whether the real problem was something much simpler.

The fix is a simple mental picture. Put whatever you are changing in the middle, like the knot of a bowtie:

```text
  LOOK BACKWARD                       THE MIDDLE                    LOOK FORWARD
  Where does the work come from?      Smallest clean change         What happens next?
  ------------------------------      ---------------------         ------------------
  Screens, mobile apps, forms   \                                 / Saved data and records
  Old links and background jobs  ====> [ YOUR FIX / FEATURE ] ===>  Reports, PDFs and exports
  File imports and permissions  /                                 \ Emails, billing, docs
                                      <=== CHECK BOTH WAYS ===>
```

Look backward first. Look forward next. Make the smallest clean change in the middle. Check both directions before you ship.

---

## Three kinds of work

Not every task deserves the same process. My Way picks the lightest track that fits:

| What you are doing | What the AI does first | How it finishes |
|---|---|---|
| **Fixing or changing something** | Maps what feeds into it and what depends on it | Proves the bug first, makes the smallest fix, checks both ways |
| **Adding a new feature** | Checks real evidence, writes one clear question and a testable guess | Picks the simplest option, maps side effects, sets a review date |
| **Starting a new product or launch** | Tests assumptions before building, sets clear stop rules (kill criteria) | Plans a safe rollout (flag, rollback, monitoring) and checks results later |

A quick one-file fix stays fast. A risky product launch gets real guardrails.

---

## Five rules the AI has to follow

1. **Warn before guessing.** If a rule, document, customer need, or data detail is not verified, the AI stops with a clear `[RESEARCH REQUIRED]` or `[DECISION REQUIRED]` note instead of quietly making it up.
2. **Keep it small and clean.** Minimum work to solve the real problem. No unrelated edits, no surprise rewrites. If the change cannot be explained plainly in three lines, simplify it first.
3. **Know when a machine can check the work.** If automated tests can prove the result, define the test and let the AI loop until it passes. If the task depends on human taste, product judgement, or legal rules, pause early for a human check.
4. **Prove it failed, then prove it works.** Watch a test fail before fixing a bug, or run the cheapest possible check before building a big product bet.
5. **Show real proof and wait for your yes.** Every task ends with three honest headings: **Fixed**, **Deliberately left (why)**, and **Not verified**. Nothing gets pushed, published, or sent without your approval.

---

## A real 20-second example

**Request:** *"Change the English labels like `Salary Type` to `Salary type`."*

- **Without a check:** Changing the labels quietly broke spreadsheet imports because the importer matched column headers word for word, including capital letters.
- **With My Way:** Before editing anything, the AI looked forward and spotted the downloadable template, the fallback language file, and the exact-match importer. It wrote failing tests first, synced the files, added a two-line backwards-compatible fix so old customer spreadsheets kept working, ran all 6 tests (`OK`), and stopped before committing to ask for approval.

---

## Setup on your laptop (2 commands)

Works on macOS and Linux. No extra packages to install.

```bash
git clone https://github.com/ezapmar/my-way.git ~/projects/my-way
bash ~/projects/my-way/scripts/install.sh --apply
```

Run `bash ~/projects/my-way/scripts/install.sh` without `--apply` first if you want a preview. It links `my-way` into Claude Code (`~/.claude/skills/`), Codex / Cursor / OpenCode (`~/.agents/skills/`), and Gemini (`~/.gemini/config/skills/`).

To link into one specific project as well, pass `--repo /path/to/repo --apply`. To remove the links cleanly later, pass `--uninstall --apply`.

### Everyday use

- **Fixing a bug:** `/my-way Fix the broken date filter on the export screen`
- **Building a feature:** `/my-way Help managers see quarterly totals without exporting spreadsheets`
- **Exploring a new product:** `/my-way Scope an external sharing link for auditors`
- **Quick diff check (optional):** Run `bash ~/.agents/skills/my-way/scripts/bowtie-scan.sh` in any project to see which risky areas your current changes touch.

---

## Does it actually work?

We ran 6 isolated tests (3 realistic scenarios, each run once without My Way and once with it) and graded every run on 6 clear process checks (18 checks total).

- **Without My Way:** 7 / 18 (39%)
- **With My Way:** 17 / 18 (94%)

Full results, honest caveats (strong models already catch obvious traps on their own, and Modes B and C can feel wordy), and two open improvements live in [evals/ablation-2026-11.md](evals/ablation-2026-11.md) and [papercuts.md](papercuts.md).

---

## Keep your team's rules private

Do not fork this repo to add company secrets or internal rules. Drop a private overlay file (`.claude/skills/my-way-overlay.md` or `.my-way-overlay.md`) and an optional `.my-way-veins.conf` file inside your own private project. My Way picks them up automatically. See [overlays/README.md](overlays/README.md).

---

## Files

| File or folder | What it does |
|---|---|
| [SKILL.md](SKILL.md) | The core workflow the AI reads when My Way starts (under 200 lines) |
| [spec.md](spec.md) | Short contract of what My Way must and must not do |
| [references/](references/bowtie-veins.md) | Detailed guides loaded only when needed (inquiry, decisions, veins, research radar) |
| [overlays/](overlays/README.md) | Template for keeping your team's private rules outside this repo |
| [evals/](evals/ablation-2026-11.md) | Test scenarios and ablation results |
| [papercuts.md](papercuts.md) | Friction log for improving My Way from real use |
| [scripts/](scripts/install.sh) | Installer, diff scanner, and skill linter |
| [REFERENCES.md](REFERENCES.md) | Books, papers, and engineering posts behind each rule |

---

MIT Licence. See [LICENSE](LICENSE).

<sub>The AI does the legwork and checks the edges; the judgement stays yours.</sub>
