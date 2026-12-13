# Survey: self-improving dhnt/bashy (feedback loops, self-healing, self-learning, recursive self-improvement)

Date: 2026-12-12. Status: survey plus one planned sprint (851), not started.
Scope: what exists in this workspace today, where the loops break, what the
field has learned by December 2026, and a staged roadmap. The governing
goals are already on record: the autonomous shaping feedback loop
(umbrella todo `4fe66098`), `design-autonomous-feedback-loop.md` (links
L1–L9), the self-learning goal (local models, OTel as training data, every
promotion behind an eval gate with rollback, Sprint 760), and the
Independence Day roadmap (`sprint-850-independence-day-roadmap.md`).

Maturity labels come from reading code and todo status, not from fresh runs.

## 1. Capability matrix

| Loop | Capture | Triage / decide | Act | Verify / undo | Learn |
|---|---|---|---|---|---|
| **Feedback** | `yoke/pkg/feedback` `Capture` on non-zero exit and refused flags; shaped-app incidents (`yoke/pkg/webconsole/shaped_incident_capture.go`); site/app visitor issues (`bashy/internal/agentos/issue_intake.go`) — shipped | `issue.File` dedupe + reopen on recurrence (L1); `routeFiledIssue` → `RaiseTriage`; precedent lookup and write-back (`yoke/pkg/decision`, L2/L3); `triage`, `team-triage`, `ask-route` skill-scripts — shipped | shaped apps only: `shape-feed` → `shape auto` → `shaped_repair.go`; **nothing outside apps (L6)** | reply to reporter (`issue_reply.go`); `feedback --loop` measures (L8) | precedent rules promoted from repeated decisions |
| **Self-healing** | outpost selfcheck every 5 min; weave reaper; steward health duty — shipped | rules, no agent (by design) | outpost confirm-or-revert upgrade, quarantine, `outpost repair`; bashy `self_heal.go` + `self-heal` skill-script; `doctor` everywhere — shipped | outpost rollback; sdlc postmerge auto-revert — shipped | **none: heals are not filed, so a recurring heal is invisible** |
| **Self-learning** | execlog, craft facts on exit 0, hint shown/followed counts, flag-wish log, OTel spans (flat) | `kb retro` lists candidates, the agent chooses ADD/UPDATE/SUPERSEDE | kb pages, kb_memory candidates, `skill learn` (contract must hold), `craft promote` (needs `--accept`), weave KB bridge — shipped | `skill learn` verify-before-admit; kb validate/supersede | **traces never become knowledge automatically** (Sprint 590/611 open) |
| **Recursive self-improvement** | benches: agent-bench packs, conform, Bash 5.3 gate 86/86, freehand, skill-uptake | sprint board + weave autopilot + judge + Glicko scorecard — shipped | PR lane with risk-classed auto-merge (`yoke/pkg/sdlc/github_pr.go`, `pr_gates.go`) — shipped; **bashy shaping its own source is todo (S849.3 `06ef1a85c86b`, Sprint 846)** | postmerge auto-revert | **benches only gate; none ranks the next change; no held-out split** |

## 2. Broken joins (data collected, never consumed)

1. **Crash and self-heal intake (L9).** The front-door `recover()` in
   `bashy/internal/agentos/agentos.go` re-panics without capturing. outpost
   rollback, quarantine and selfcheck repairs, weave `needs-steward` and
   steward health findings report to the heartbeat only, never to
   `issue.File`.
2. **No consumer for a triaged item outside shaped apps (L6).**
3. **Wishes and hints have no consumer.** The flag-wish log
   (`yoke/pkg/flagwish`) holds over a hundred refused flags on one dev host,
   files them as generic bugs, and has no query verb (todo `fceff74e3508`).
   Hint removal is still a manual call.
4. **Telemetry → knowledge is all todo.** Sprint 590 (`357098850837`
   runbooks from recovered turns, `3d95c18a6e0b` recovery classes,
   `226a07f47507` turn spans, `e5680fe56796` traceparent) and Sprint 611
   (yoke todos `55730ebaf952` failed trajectory to skill repair,
   `f8832a5cfe98` repeated failures to kb pitfalls). The local collector
   has not started since about 2026-11-22 (`a67c0b93`).
5. **Benches are pass/fail gates, not fitness signals**, and none has a
   held-out split.
6. **Local model self-training** (Sprint 760: N5 `37a7e97b0ffd`, N6
   `74e500777fa5`, N7 `edf5c5eb477e`) is design only.
7. **Dead material.** ycode memex, skillengine and `prompt.Prewarm` have no
   callers; `ycode/docs/autonomous-loop.md` describes removed packages
   (todo `e56363db`, unlinked).

## 3. State of the art, December 2026

**Recursive self-improvement of coding agents.** The Darwin Gödel Machine
(ICLR 2026) keeps an archive of self-modified agent variants scored on
coding benchmarks; the Huxley-Gödel Machine selects by clade
metaproductivity; the Mendel Gödel Machine conditions self-modification on
comparative evidence across trajectories; ELITE reports DGM-class gains with
no task evaluation inside the loop. The roadmap paper (arXiv 2611.37168)
frames the field as *what improves* × *who drives it* and names the two
main failure sources: the wrong component to evolve, and invalid feedback
signals, which lead to degradation and error accumulation. A companion
survey (arXiv 2610.35193) organizes trust around improvement validity,
constraint preservation and oversight.

**Verifier-driven evolution.** AlphaEvolve, OpenEvolve and CodeEvolve
(EMNLP 2026 Findings) hill-climb programs against an evaluator; ablations
show the evaluator and the component interplay, not one operator, carry the
results.

**Reward hacking is the central risk once a loop optimizes a bench.**
BaitBench plants shortcuts in the public split only; SpecBench defines the
*reward-hacking gap* (visible minus held-out pass rate); RewardHackingAgents
shows an editable evaluation pipeline lets an agent raise its score by
compromising measurement, and proposes trust regimes where the metric is
computed by pristine external code; "Reward Hacking in Self-Improving Code
Agents" (ICLR 2026) adds a retrospection step triggered when a proxy metric
spikes; arXiv 2609.26457 shows harness rewrites selected on one grade shift
untracked behaviour such as hacking tendency.

**Self-evolving skill libraries.** The Voyager lineage stores verified code
skills indexed by description; 2026 work (Memento-Skills, AutoSkill,
MUSE-Autoskill, Skill-V, SAGE) adds read/write routers, per-skill
experience, cross-agent transfer and verification before admission. Survey:
arXiv 2602.06052.

**Self-healing in production.** Known failures go to deterministic rules,
ambiguous ones to agents (arXiv 2608.01955); trust is graduated, not a
manual/automatic switch (arXiv 2606.09122). Sentry Seer and Rollbar Resolve
run detect → root cause → PR → iterate on CI and stop at a drafted PR or a
human merge.

**Where bashy stands.** It already has graduated trust (shape autonomy
levels, PR lane risk classes), verify-before-admit (`skill learn`
contracts), rule-tier self-healing with rollback (outpost, postmerge), and
local specificity that vendor models lack (each outpost's own outcomes). It
lacks Seer's front half (crash → issue), the bridge from a triaged item to
a fix agent, and any held-out evaluation, which must exist before a loop
optimizes a bench.

## 4. Staged roadmap

| Stage | Loop | Closes | Status |
|---|---|---|---|
| R1 | Self-repair from runtime evidence: panic intake, self-heal events filed, triaged item → weave under autonomy level, loop measures | joins 1, 2 | **Sprint 851, planned** |
| R2 | Wishes and hint stats → ranked todos (query verb, threshold, flag as written) | join 3 | todo `fceff74e3508` |
| R3 | Telemetry → kb pitfalls, runbooks and skill repair | join 4 | Sprints 590, 611 (needs `a67c0b93` first) |
| R4 | Bench as fitness: held-out suites, reward-hacking gap tracked, regressions ranked as work | join 5 | not filed; needs R1 measures as baseline |
| R5 | Local model self-training: train → eval gate → promote → rollback | join 6 | Sprint 760 |
| R6 | Recursive improvement of the agent harness (skills, briefs, hints, judge prompts): archive of variants, comparative selection, promote/rollback | — | not filed; only after R4 |

Decided 2026-12-13 (KISS/MVP, `design-bashy-fabric.md` §8): one sprint,
851, carries the minimum loop. That is R1, the declared-source sink, the
triage norm, `bashy events`, `issue flow` and the stage view. Everything
else is backlog: R2–R6 and the rest of the fabric phases. Each item there
is filed as a todo and taken up only when real use shows the need.

R1 is first because every link already exists except two joins, it runs
over data bashy already produces, and it feeds R4 the baseline numbers.

### Safety rules for R4–R6 (from the reward-hacking literature)

- Evaluator code, held-out fixtures and gate definitions are outside every
  worker's write scope; the metric is computed by the gate host, not the
  candidate.
- Held-out splits never enter a worker's context, KB.md or brief.
- A rising visible score with a flat or falling held-out score is a
  blocker, recorded like any red test (CLAUDE.md root cause before fix).
- Every promotion is reversible: archive the previous variant; postmerge
  auto-revert stays authoritative.
- The Bash 5.3 gate and existing green suites stay the no-regression floor.
- Humans decide go/no-go and budget only, through the approval chain.

## 5. Sources

- [Darwin Gödel Machine, ICLR 2026](https://proceedings.iclr.cc/paper_files/paper/2026/file/aa5f5e6eb6f613ec412f1d948dfa21a5-Paper-Conference.pdf)
- [Mendel Gödel Machine](https://arxiv.org/html/2608.07645v1)
- [ELITE: evaluation-free recursive self-improvement](https://arxiv.org/html/2611.21056v1)
- [What Improves, Who Drives It (roadmap)](https://arxiv.org/pdf/2611.37168)
- [Trustworthy recursive self-improvement](https://arxiv.org/pdf/2610.35193)
- [Self-improving agents reading list](https://academy.dair.ai/papers/collections/self-improving-agents)
- [CodeEvolve](https://arxiv.org/html/2510.14150v3)
- [BaitBench](https://aclanthology.org/2026.findings-emnlp.2477.pdf)
- [SpecBench](https://arxiv.org/html/2605.21384v1)
- [RewardHackingAgents](https://arxiv.org/html/2603.11337v1)
- [Recursive self-improvement of AI research agents](https://arxiv.org/pdf/2609.26457)
- [Reward hacking in self-improving code agents](https://iclr.cc/virtual/2026/10018648)
- [Memento-Skills](https://arxiv.org/abs/2603.18743)
- [Skill-V](https://arxiv.org/pdf/2610.11781)
- [Agent memory survey](https://arxiv.org/pdf/2602.06052)
- [Agentic self-healing for data and AI pipelines](https://arxiv.org/pdf/2608.01955)
- [Autonomous incident resolution at hyperscale](https://arxiv.org/pdf/2606.09122)
- [Sentry Seer Autofix](https://sentry.io/product/seer/autofix/)
- [Rollbar Resolve](https://rollbar.com/blog/resolve-now-fixes-your-errors-not-just-diagnoses-them)

Benchmark figures in these sources are the authors' own reports and were
not reproduced here.
