# Research: prior art for the steward and manager workflow

Looked up 2026-12-16 (three web searches, standard depth). Owner question:
are there permissive open-source or proven solutions for this kind of
workflow, so we do not reinvent it? This page may be revisited.

**Confidence.** Read from search summaries and project pages, not from the
code. Licences and behaviour marked "to verify" must be checked at the
source before any code is taken. Figures quoted from blogs are second-hand.

## What exists

| Kind | Examples | Licence | What it does |
|---|---|---|---|
| Gating merge queue | Zuul (from OpenStack), "dependent pipeline" | Apache-2.0 (to verify) | tests each change as it will land, several at once on the assumption that those ahead pass; a failure is dropped and those behind are retested; a "window" limits how many are tested at once |
| Merge queues as a service | GitHub merge queue, Mergify, Trunk, Harness | proprietary | the same idea: a speculative commit of main plus the queued changes, fast-forward on success, optional batching |
| Parallel agents in git worktrees | Agent Orchestrator | Apache-2.0 (to verify) | several agents in isolated worktrees, one pull request each, one control surface, local or over SSH |
| | Orca (two projects of that name) | MIT (to verify) | Codex, Claude Code, OpenCode side by side in worktrees; diff review; pull request and CI status per worktree; one has a task graph agents can drive and a review handoff |
| | opentree (Go) | MIT (to verify) | one branch and worktree per session; sends review comments back to the agent that wrote the code; shows CI status |
| | Tutti (Rust) | to verify | plan, implement, test, review, ship as a configurable sequence; dashboard |
| | SwarmGit (Python) | to verify | splits a task, one worktree per part, merges back; no review queue |
| Flow practice | DORA reports; Kanban practice for teams using AI agents | published guidance | limit work in progress, small batches, measure waiting |

None of the agent tools found shows a real merge queue (ordered merges,
tested as they will land) for many agent branches. That part is solved
only in the gating systems, which know nothing about agents.

## What practice says, and what we measured

- **Review is now the bottleneck everywhere agents write code.** Reported:
  changes written by agents wait several times longer before review
  begins, and median review time rose sharply while delivery measures did
  not improve (second-hand figures). Our own board on 2026-12-16:
  seventeen submitted stories unaccepted; the day that worked accepted
  each within ten minutes.
- **The lever is a limit on work in progress at the review step**, not
  only on what is started: when the number waiting for review reaches the
  limit, nothing new is dispatched until it drains.
- **Small batches** review faster and fail less.
- **Measures named:** review latency (time until review starts), cycle
  time, work in progress, rework after merge. These match the three flow
  numbers in `plan-flow-settings.md`.
- **Low-risk changes go through automated checks** in place of a full
  review: our short path.

## What to take

No framework is adopted: the worktree-per-agent pattern is what bashy's
weave already does, and the chain of command, approvals and cross-outpost
leases are not in any tool found. Four ideas are taken:

| # | Idea | From | Where it goes |
|---|---|---|---|
| 1 | A limit on stories waiting for review; reaching it stops new dispatch until the queue drains | Kanban practice | setting F1 of `plan-flow-settings.md` (Sprint 902) and the driver (Sprint 905) |
| 2 | The gate tests queued stories together as they will land, within a window; a failure is dropped and those behind retested | Zuul | the sprint's gate at close and "accept is the merge" (Sprint 903, S903.1); removes the one-story-at-a-time queue at the gate |
| 3 | Review findings go back to the agent session that wrote the code, resumed, before a different worker is tried | opentree | the driver's "changes requested" step (Sprint 905) |
| 4 | Review latency as its own number, apart from total time | flow practice | the flow numbers (Sprint 902, S5) |

Code reuse candidate: opentree, being Go and MIT, is worth reading before
the driver's worktree and review-return code is written. Any code taken
needs the licence checked at the source and recorded, per the standing
open-source rule.

## Security notes from the prior art

- A merge queue that pushes on success holds push rights: keep that right
  in one place (the accepting step), never in a worker.
- Per-agent pull requests keep unreviewed code off the main line by
  construction, which is the property S903.1 adds.
- Tools that run agents over SSH on other machines assume the machines
  trust each other; ours do not (the hub is an untrusted relay), so their
  transport is not reusable as is.

## Sources

- https://zuul-ci.org/docs/zuul/9.4.0/gating.html
- https://mergify.com/learn/merge-queue/speculative-merging
- https://docs.trunk.io/merge-queue/how-does-it-work
- https://developer.harness.io/code-repository/use-harness-code/pull-requests/merge-queue
- https://www.augmentcode.com/tools/open-source-agent-orchestrators
- https://github.com/zaridan/orca
- https://github.com/orca-cli/orca
- https://pkg.go.dev/github.com/axelgar/opentree
- https://docs.rs/tutti
- https://github.com/rjben/swarm-git
- https://www.scrum.org/resources/blog/ai-changed-bottleneck-your-wip-limits-should-change-it
- https://www.scrum.org/resources/blog/you-need-tighter-wip-limits-ai
- https://buttondown.com/critical-path/archive/your-ai-work-isnt-slow-its-waiting-measure-the/
- https://www.coderabbit.ai/guides/ai-pair-programming
