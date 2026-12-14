# Sprint 874: steward restart and the driver's dashboard (execution plan)

Reviewed by the supervisor on 2026-12-14. The stories carry the detail; this
page fixes the order, the working model the sprint must show, and the estimate.

## The working model the dashboard shows

The owner talks to one main agent through the steward chat. That agent is the
supervisor: it reviews and trims a sprint, hands it to a manager session with
`bashy sprint handoff N --to SEAT --reviewer SEAT`, waits with
`bashy sprint wait`, reviews the delivery, accepts and reports once. Managers
run workers. The owner decides only; a decision reaches them as needs-you.

## Stories, in order

| Order | Story | Repos | Proof |
|---|---|---|---|
| 1 | `43999b5f3049` steward restarts after a stop | bashy, yoke | start, stop, start tests on the CLI and window paths |
| 1 | `eae73ba9eff4` the reserved reviewer accepts after take | yoke | `go test ./pkg/weave/ -run 'Reviewer|Handoff'` |
| 2 | `c2bcb3989fd1` dashboard data: steward, quota, sessions with role, work | yoke, bashy | `go test ./pkg/board/...` and the `--expand` output |
| 3 | `a0334b2dad36` dashboard web endpoints | yoke | handler tests with a fake room card |
| 4 | `da6f75b53863` the dashboard inside the Steward app (owner 2026-12-14: no separate page or tray item) | yoke, bashy | asset and contract tests; browser check on the gate host |
| 5 | `398eebc3602d` Steward chat: names who answers, steers a session, speak-to-type | yoke | endpoint tests; sandbox run where a chat request ends in a handoff |

The two stories at order 1 are independent. Stories 2 to 5 form a chain.

## Estimate

45 to 60 minutes from handoff to handback, from the measured Sprints 870 to
873 (17 to 21 minutes each for three or four stories). The floor is the chain
of four dependent stories, the yoke-then-bashy pin updates and the browser
check on the gate host.

## Not in this sprint

Spoken replies and hands-free conversation; a hosted deploy; any control on
the page beyond those the stories name.
