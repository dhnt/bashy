# Study: what dhnt/bashy can adopt from DGM and HGM

Date: 2026-12-13. Status: decided (owner delegated). The pilot is filed
as backlog todos (E.1–E.5); not scheduled until the loop has real data. It refines roadmap stage R6 of
`survey-self-improving-bashy.md` and the change lane (F4) of
`design-bashy-fabric.md`.

The two systems:

- **Darwin Gödel Machine (DGM):**
  [github.com/jennyzzt/dgm](https://github.com/jennyzzt/dgm). Apache-2.0,
  ICLR 2026.
- **Huxley-Gödel Machine (HGM):**
  [github.com/metauto-ai/HGM](https://github.com/metauto-ai/HGM).
  Apache-2.0, ICLR 2026 oral. It is adapted from DGM.

Both are Python research code that runs model-generated code in Docker
against SWE-bench and Polyglot. The notes below come from reading their
outer loops: DGM's `DGM_outer.py` and `self_improve_step.py`, and HGM's
`hgm.py`, `tree.py` and `config.yaml`.

## 1. How they work

**DGM: an open-ended archive.** Each generation:

1. **Choose parents** from the archive with the default rule
   `score_child_prop`. The weight is sigmoid(10·(score−0.5)) ×
   1/(1+children). Good agents are preferred, but agents that already have
   many children are discounted, so exploration continues.
2. **Pick something to fix** for each parent. It is either a task that
   parent failed, or a known failure class: empty patches, stochasticity,
   or context overflow. Each special class is chosen with a fixed
   probability (0.25 in the code shown) when it applies.
3. **Diagnose.** A strong model reads the failure log and the agent's
   own code, then returns one `improvement_proposal` and one
   `implementation_suggestion`.
4. **Self-modify.** The agent applies that suggestion to its own code
   (`coding_agent.py` and `tools/`). The result is a patch on the
   parent's commit.
5. **Evaluate in stages.** The child runs on a small task set first. It
   goes on to larger sets only if it clears a threshold. The full
   evaluation threshold is the second-best score in the archive.
6. **Keep it.** Every child that compiles enters the archive
   (`keep_all`). Variants that look weak now can still be stepping stones
   later.

**HGM: judge a variant by its clade, and spend evaluations wisely.**

- **Tree.** Every variant is a node holding a list of per-task
  pass/fail results (`utility_measures`).
- **Clade metaproductivity.** To decide which node to expand next, HGM
  pools the evaluations of each node's whole subtree, its descendants
  included. It then samples with Thompson sampling over
  Beta(1+passes, 1+fails). A node is worth expanding if its descendants
  do well, not only if it does well itself.
- **Expand and measure are separate decisions.** HGM expands while
  `n_task_evals^alpha ≥ number of nodes` (alpha 0.6). Otherwise it
  measures: Thompson sampling picks a node, which runs **one** more
  unseen task. The loop is asynchronous and anytime, under a hard budget
  (`max_task_evals`, 800 in the shipped config).
- **Exploit as the budget runs out.** `beta` sharpens the posterior as
  the budget is spent.
- **Final choice.** The best agent is picked from the evaluations, not
  from the latest generation.

## 2. What maps onto bashy that already exists

| DGM/HGM concept | bashy today |
|---|---|
| agent code being evolved (`coding_agent.py`, `tools/`) | the agent harness: Bash# skill-scripts (`examples/*`), worker briefs, kb pages, hint and triage rules, judge prompts. All of it is shapeware data and scripts, not the Go engine |
| variant = git commit, archive = list of commits | `pkg/src` lineage and `refs/shaping/<p>/line`; every candidate is already a commit |
| sandboxed run of model code | `shape/contain`, on the gate host (never the dev box) |
| benchmark tasks with pass/fail | agent-bench packs (l1, l2, spec2src, skill-uptake, shapeware), freehand, the Terminal-Bench pilot, conform contracts |
| diagnose a failed task → one proposal | intake → triage → item: a recorded root cause, then one change |
| failure classes (empty patch, stochasticity, context) | recurring failure classes and fix classes (todo `f1b961c5`), recurrence-after-fix |
| staged evaluation | PR-lane gate classes; "unit-check before full run" |
| ranking under uncertainty | the Glicko manager scorecard in `sprint_ladder_scorecard.go`, a Bayesian rating like HGM's Beta posteriors |

bashy has one signal that neither paper has: **real outcomes**. An item
closed without recurrence counts as a pass. A post-merge revert or a
recurrence-after-fix counts as a fail. These are Bernoulli results, the
same unit HGM consumes, and they come from real use instead of a
benchmark (S851.4 measures them).

## 3. What to adopt, and how

These are adopted as **algorithms**, reimplemented in Go per the
language rule, citing both papers. No Python, Docker or vendor packages
are pulled into the stack (Independence Day). Both licenses are
Apache-2.0, so copying is permitted, but it is not needed.

1. **Archive, not hill-climbing.** Every passing variant of a harness
   target is kept as a lineage ref with its evaluation record. The
   current best stays active, and older variants stay selectable.
2. **The HGM loop as the selection policy.** That means Thompson
   sampling over clade-pooled pass/fail results, expand vs measure
   decided by `n^alpha`, and one task evaluation per step under a budget.
   It is about 100 lines over existing records. DGM's `score_child_prop`
   is kept as the baseline to compare against.
3. **The DGM diagnose step as the change brief.** A failure becomes one
   proposal and one implementation suggestion. This is the same shape as
   triage → item → change, so the same lane runs it.
4. **Staged evaluation tied to cost.** First a small pack slice, then the
   full pack, then the held-out suite, the last only on the gate host.
5. **Two kinds of utility.** Benchmark pass/fail during exploration, and
   real-outcome pass/fail (no recurrence, no revert) after promotion.
   Promotion keeps going through the one change lane: policy, PR lane,
   watch then revert.

**What not to adopt:**

- **Agents editing the Go engine or the evaluator.** The engine stays
  frozen at its gates.
- **`keep_all` without a held-out check.** Both papers optimize the same
  benchmark they report on. bashy keeps a sealed held-out split on the
  gate host and treats the visible-vs-held-out gap as a blocker, per
  the reward-hacking literature in the survey.
- **Premium-vendor outputs as training data.**
- **Unattended promotion to the stack target.**

## 4. Pilot (backlog)

| Step | Scope |
|---|---|
| P1 | Archive records: variant = lineage ref plus per-task pass/fail events on the timeline; a read verb that shows the tree and posteriors |
| P2 | Selection: HGM Thompson sampling with clade pooling, `n^alpha` expand/measure, budget; DGM `score_child_prop` baseline; unit tests on synthetic trees |
| P3 | Loop as a Bash# skill-script over existing verbs (weave run, contain, agent-bench pack, `shape` change). Target: **one** harness piece, e.g. `triage.bsh` or the worker brief; local models first |
| P4 | Evaluator: sealed held-out slice of the same pack on the gate host; the gap is reported and blocks promotion |
| P5 | Promote the best variant through the change lane; then track real-outcome utility for it |

The pilot's acceptance has three parts:

1. On a budget of a few hundred task evaluations, the loop finds a
   variant whose held-out score beats the incumbent's, with no growth in
   the hacking gap. If it doesn't, the loop reports that honestly.
2. The archive and the posteriors are inspectable with a command.
3. Promotion goes through the normal lane.

It depends on agent-bench packs being runnable unattended on the gate
host, and on `skill-uptake` live calibration. F4 is not required, since
the pilot can promote through today's `shape` flow for skill-scripts.

## 5. Similar work worth tracking

- Mendel Gödel Machine (comparative evolution)
- ELITE (no task evaluation inside the loop)
- AlphaEvolve, OpenEvolve and CodeEvolve (evaluator-driven program
  evolution)
- SICA (an agent editing its own codebase)
- The skill-library line: Voyager, Memento-Skills, Skill-V

All are cited in `survey-self-improving-bashy.md`.
