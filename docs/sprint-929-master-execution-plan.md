# Sprint 929 master execution plan: bounded auto evolve (MVP)

Date: 2026-12-18. Status: reviewed, in backlog, not started. Written at
the supervisor review the owner asked for on 2026-12-18; it is the first
sprint reviewed by the rule it builds (story S929.4).

## Goal

Auto evolve runs with no person in the loop only where the work is
bounded. Last week it was not: the todo store shows 756 items opened and
325 closed from 2026-12-11 to 2026-12-17, and the effort was stopped.

Owner rules of 2026-12-18 this sprint builds in:

- **Auto fix only what is inherently bounded.** Bugs and runtime errors
  mostly are; features are not. A feature enters automation only as a
  reviewed, costed sprint.
- **A sprint is bounded.** A supervisor of a high band reviews it before
  handoff and fixes its spec for cost, tests and judge. Over budget, it is
  closed in a good state and the supervisor plans a new sprint from the
  current goal.
- **The review has three steps:** inspect the code and never assume; cut
  to KISS/MVP and file advanced features as todos for a later review;
  follow best practice and research what is uncertain.

## What the review found at source

The stories were written from discussion. Inspection showed most of what
they asked for is already built:

| Area | Already built | Where |
|---|---|---|
| Triage outcomes | the steward's triage duty gives each item one of fix, park, known, reject; a fix gets priority and points | `bashy/internal/agentos/triage_duty.go`, `plan-steward-triage-duty.md` |
| Stop rules | priority floor, depth cap, root budget in sprints, three failed fixes go to the owner once | `supervise_fixes.go`, `yoke/pkg/ask/supervise.go` |
| Discoveries | a finding made during a fix returns to intake with its parent; never added to the running sprint | Sprints 879 and 880 |
| Parking | a parked item is promoted on its second sighting | `yoke/pkg/issue/intake.go` |
| Supervisor review | `sprint supervise` refuses dispatch without trims, a measured estimate and a brief; the reviewer keeps acceptance | `yoke/pkg/weave/sprint_supervise.go` |
| Clean close | `sprint end` requires committed, pushed, pinned, every story closed, and a passing gate when one is given | `bashy sprint end` |
| Declared sources | a watch rule with an intake sink files through `issue.File`, with identity from source and native id | `yoke/pkg/watch/intake.go` |
| Diff size | files and insertions of a run against its base | `yoke/pkg/weave/weave_review.go` |

What is not built, and is this sprint:

| Gap | Evidence |
|---|---|
| No stop rule looks at kind: a triaged feature starts unattended like a bug | `canFix`; `routeSourceTodo` in `yoke/pkg/shape/triage.go` |
| The supervisor is leased at band 4, the same as the manager | `supervise_duty.go` |
| Judge, test level and a hard stop are not recorded at handoff | `sprint_supervise.go` |
| Nothing acts when the budget is spent; the cutoff is a decision point by design | `weave_story_box.go`; a 2-hour box stood 69 hours overdue |
| No size gate on a fix | no match for a size or over-scope gate in `yoke/pkg`, `bashy/internal` |
| Intake refuses kinds other than bug, feature, runtime, in two places | `issue/intake.go`, `watch/intake.go` |
| No command lists the declared sources | no `bashy source` verb |

## Stories, in order

One worker takes the stories in this order. Sizes are points on the
ladder's scale (1, 2, 3, 5, 8; estimated at 5, 8, 12, 20 and 30 minutes of
agent work). Corrected 2026-12-18: this line first said one point was
about half an hour, which the code contradicts.

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S929.4 `7db3a0a4` supervise gate: band 5, judge, test level, hard stop recorded | 2 | yoke, bashy | unit | tests, and a short review by another vendor |
| 2 | S929.5 `a0fcfbfd` hard stop: past budget, close in a good state, wake the supervisor | 3 | bashy, yoke | limited integration, sandbox on the gate host | tests, and a short review by another vendor |
| 3 | F2.5 `ed2945e6` bounded kinds: only kinds on the list (default bug) start a fix unattended | 1 | yoke, bashy | unit | tests, and a short review by another vendor |
| 4 | S851.9 `413d3d0b` spree check, first cut: size against points, new dependency | 2 | yoke | unit | tests |
| 5 | F2.1 `536a436d` intake accepts every kind word | 1 | yoke | unit | tests |
| 6 | F2.4 `93b2de72` `bashy source ls` | 1 | bashy (examples) | the skill-script's test | tests |

Dependencies: story 2 reads the hard stop story 1 records. Stories 1 and
3 both change the supervision limits in `yoke/pkg/ask/supervise.go`, so
they go to the same worker in sequence. The rest are independent.

Six stories is one over the usual five. Story 6 is the first to return
to backlog if the budget runs short.

## Spec: cost, tests, judge

- **Cost.** Ten points. Expected three hours of agent work; hard stop six
  hours. This is from the sizing rule, not from measured delivery times:
  the measured history is read through `sprint supervise --history`, which
  needs a supervisor lease this review did not hold. The supervisor who
  dispatches replaces it with the measured basis, as `supervise` requires.
- **Tests.** Per story as in the table. Unit tests of the touched
  packages only during the sprint. The one sandbox test (story 2) runs on
  the gate host with stand-in agents and no person. No full regression
  per story; the full gate runs once, at close.
- **Judge.** Passing tests decide. Stories 1, 2 and 3 change what starts
  with no person, so each also gets one short review by an agent of
  another vendor (spec, design, security, tests present and passing; one
  round). Acceptance stays with the supervisor, never the worker.
- **Agent identity.** Stories 1, 2 and 3 touch steward duties in
  `bashy/internal/agentos`. The agent-identity judge
  (`shapeware/agent-identity`, `bashy dag -f dag.md source`, `build`,
  `test`) runs once at close on the candidate pins, on a claimed gate
  lane, with revisions and assertion results recorded.

## Handoff notes

- Start on current heads: fetch, `bashy mod drift`, bump touched pins,
  build and unit tests green before the first story.
- Producer first: yoke changes are pushed before the bashy pin that
  consumes them; the umbrella pin last.
- No containers, virtual machines or heavy suites on the dev box; they
  run on the gate host only.
- A red test that was green: root cause recorded before any fix.
- Anything found on the way is filed with its parent and no sprint. No
  story is added to this sprint.
- No deploy. Done is merged and verified on the gate host; it ships with
  the next release train.
- Every new or changed error names the cause and the command that fixes
  it.

## Filed for later, each needing its own review first

| Todo | What |
|---|---|
| F2.1b `0a193b95` | structured intake fields; one identity helper for the older routes |
| F2.4b `0e14013e` | `bashy source add`, `rm`, `test` |
| F2.5b `0c01d32b` | severity word, grading by a rule file, no automatic p0 on runtime reports, written meaning of the levels |
| S851.9b `d0d46930` | the other spree checks, the shaped-app path, totals per item |
| S929.4b `e23468d4` | lock on the reviewed fields, no story added to a running sprint, test-level default table, per-story review record |

## Step three of the review: practice and research

Nothing here needed a fresh search. A fixed scope with a separate
acceptor, a time-box whose unfinished items return to the backlog, and an
allow list with a safe default are common practice. The thresholds of the
spree check keep the sources already on its story.

## Not checked

- Whether the settings of Sprint 902 and the water mark of Sprint 914 are
  active in the installed binary. `WaterMarkDays` exists in the
  supervision limits.
- How a declared watch rule is kept running between ticks (the schedule
  entry). Story 6 only lists rules.
- Measured delivery times, as said under cost.
