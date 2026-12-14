# Sprint 875: everything on the Steward dashboard is a gauge (execution plan)

Reviewed and trimmed by the supervisor on 2026-12-14 (KISS, MVP, rod not
fish). The stories carry the detail.

## The rod

A gauge is a data entry, not code. One table lists every gauge (cue, the
panel field it reads, thresholds, the detail it opens, the CLI verb). One
evaluator turns the table and the board into records. The records are written
to one local file and drawn by one part. Adding a gauge is one entry. This
follows the owner rule "One UI part, every tool" in `CLAUDE.md`.

## Stories, in order

| Order | Story | Repos | Proof |
|---|---|---|---|
| 1 | `73dc07205f5` S875-1 gauges from data: table, evaluator, local file, one part | yoke, bashy | evaluator, file and component tests; no per-gauge threshold left in `stats.js` |
| 2 | `de0c4c30c8d5` S875-2 decisions gauge opening the existing needs-you cards | yoke | evaluator test; DOM test on the gate host |
| 2 | `774893a8deed` S875-3 ready gauge: closed sprints the installed build contains | yoke, bashy | fixture-repository tests |
| 2 | `f3372a2d8603` S875-4 flat tire (stalled session wakes the supervisor) and odometer | yoke | fake-clock tests |
| 3 | `a98c118c88b1` S875-5 manager on request: prove the dispatcher route, close gaps | yoke | fake-pool route test |

Story 1 comes first. Stories 2 to 4 are entries in its table and may run in
parallel once it is merged. Story 5 is independent.

## What the review found already built

- Needs-you cards with the recommendation marked and a one-click answer
  (`renderNeeds`, `POST /api/sprint/needs/{id}`): story 2 reuses them.
- The pool lease that tries warm seats and then starts a candidate
  (`pkg/agentpool/lease.go`): story 5 proves it and fixes only what fails.
- The view catalog (`dhnt.view/v1`): the gauge joins it as one block type.

## Estimate

35 to 45 minutes from handoff to handback. Sprint 874 took 43 working minutes
for seven stories (83 minutes with a 40-minute stall). The floor here is story
1 before the rest, the yoke-then-bashy pin updates and one browser check on
the gate host.

## Left out

Backlog todo `e53abe2a`: check engine, service due, pool seats, estimate
against elapsed, the trip log, gauges on today and `/sprint/`, member and
visitor facets, posting the file to the hub.
