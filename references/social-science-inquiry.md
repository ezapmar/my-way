# Social-Science Inquiry for New Features and Products

Adapted from Raymond Quivy and Luc Van Campenhoudt, *Manuel de recherche en sciences sociales* (1995), stripped of academic ceremony and engineered for fast product and software work. Load this file on **Mode B (New Feature)** and **Mode C (New Product / Release)**, or whenever Step 2 escalates to **L3 Structured Research**.

## The Three Acts

1. **Act I: Rupture (Break from assumptions).** Most product failures happen because a team treats its own intuition as fact. Rupture forces you to formulate a genuine question and expose hidden biases before designing anything.
2. **Act II: Construction (Build a testable model).** Name your analytical lens (*problématique*) and turn opinions into falsifiable hypotheses that can actually lose when tested.
3. **Act III: Verification (Confront reality and interpret deviations).** Compare what happened against what the hypothesis predicted. The deviations, not the confirmations, are the real finding.

---

## The Seven-Step Inquiry Arc (Compressed for Builders)

### 1. Opening Question (*Question de départ*)
Write **one sentence** before collecting data or sketching UI. It must pass three strict tests:
- **Clear:** Every key term is concrete and unambiguous (no buzzwords such as "modern", "better", or "seamless").
- **Feasible:** Answerable with the time, access, users, and data you actually have.
- **Genuine (pertinent):** Studies what is actually happening rather than smuggling a preferred solution or moral judgement into the phrasing.
  - *Bad:* "How do we build an AI dashboard so users engage more?" (assumes an AI dashboard is the answer).
  - *Good:* "Where do team leads currently abandon weekly reporting, and which missing signal causes them to export raw CSVs instead?"

Also list: **What we do not know** and **Explicit non-goals**.

### 2. Bounded Exploration Salvos
Defeat *insatiable reading* (*gloutonnerie livresque*), whose modern form is firing 10 parallel research agents before knowing what you are testing.
- **One salvo = at most 3 to 5 sources or 2 to 4 distinct angles** (for example: current codebase reality, user/support evidence, competitor mechanics, operational/compliance constraints).
- **Real user conversations vs agent synthesis:** Agent literature scans do not replace talking to real users or reading raw support/churn records. Agents summarise known patterns; raw user contact brings surprises.
- **Mandatory pause between salvos:** Synthesise what changed. If the salvo exposes a flaw in the premise, **rewrite the *question de départ*** before running another salvo.

### 3. The Lens (*Problématique*)
Before drafting hypotheses or solutions, write **one sentence** naming the angle you are choosing and what you are trying to explain:
> *"This work examines [problem] through the lens of [chosen angle], aiming to explain [specific mechanism] rather than [excluded angles]."*

Skipping this step produces scattered hypotheses and bloated feature scopes that try to solve three unrelated problems at once.

### 4. Falsifiable Hypothesis Table
Every hypothesis must state a concrete relationship and name **what would refute it**. A statement without a refutation condition is a belief, not a hypothesis.

| Hypothesis | Expected observation | What would refute it | Base-rate confidence % |
|---|---|---|---|
| Example: Users export raw CSVs because the UI lacks cross-period totals, not because they need custom formulas. | 70%+ of sampled exports are pasted into templates that only sum totals by month. | >40% of sampled users write custom formulas or join external datasets in Excel. | 60% (reference class: prior reporting requests) |

*(Rule: Do not run Salvo 2+ until this table exists. Salvo 1 explores; subsequent salvos test hypotheses.)*

### 5. Observation with Epistemic Hygiene
Define **what** proves or refutes each hypothesis, **in whom** (exact segment, cohort, or dataset), and **how** (code analysis, logs, user interviews, cheapest prototype test).

Every factual finding MUST carry an explicit epistemic tag and source:
- **`verified`:** Directly observed in primary code, logs, official documentation, or raw user data (with file path, query, or URL).
- **`claim`:** Stated by a vendor, secondary article, or stakeholder without direct verification.
- **`unknown`:** Checked and not found, or not yet checked.

**Hard rules (Altman & Bland):**
- Quarantine `unknown` lines; never use them as supporting evidence.
- **Absence of evidence is not evidence of absence.** ("Not mentioned on the pricing page" does not mean "unsupported".)
- **Steel-man the opposite:** State the strongest case *against* your preferred hypothesis before collecting confirming data.

### 6. Analysis of Deviations
Compare observed findings against the Hypothesis Table:

| Hypothesis | Observed finding (with tag) | Match or Deviation | What the deviation teaches |
|---|---|---|---|

Never bury contradictions. A report that only confirms every hypothesis was not testing anything.

### 7. Conclusion That Compounds
End inquiry with three concise outputs:
1. **Executive summary:** At most 5 numbered, decision-relevant findings (plain prose, no jargon padding).
2. **Product / engineering consequence:** Feed directly into the **Bowtie Map** (Step 1) and **Decision Frame** (`references/decision-and-release.md`).
3. **Open seeds:** 1 to 2 newly discovered questions worth tracking for later cycles.

---

## Three Classic Inquiry Traps (Red Lines)

1. **Insatiable reading:** Endless web searches or multi-agent fan-outs without salvo limits or interim synthesis. *Fix:* Cap salvos at 3 to 5 sources and pause to judge.
2. **Data without hypotheses:** Gathering metrics or building prototypes with no falsifiable claim. *Fix:* Write the Hypothesis Table before Salvo 2 or any build.
3. **Inflated language:** Vague strategy prose hiding shallow evidence. *Fix:* 5 crisp findings max; define every term on first use.

---

## The 4-Question Deepening Protocol

Whenever stakes are high, or the user asks for a **"deeper version"** (deeper, NOT bigger), answer these four questions before writing the plan or prompt:

1. **Best practitioner blind spot:** What would the strongest practitioner in this domain do here that was not asked for?
2. **Rawest primary material:** Instead of starting from summaries or second-hand notes, what raw primary artefact (raw SQL/logs, source code, primary statute, verbatim user transcript) should we start from?
3. **Concrete instruments:** Which specific tools, scripts, queries, or tests would a specialist run here?
4. **External proof:** Outside of us agreeing with each other, what external criterion (data, third party, live test, benchmark) would prove the result is right?

Then tighten the work around those four answers without expanding scope.
