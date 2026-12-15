---
id: a98c118c88b1
kind: feature
title: 'S875-5 Manager on request: prove the dispatcher route end to end and close its gaps'
seq: 4453
status: done
priority: p2
created: 2026-12-14T23:16:23.178899Z
assignee: codex-18e8febc
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
closed: 2026-12-15T00:20:43.405177Z
closed_by: claude-fable5.2
---

Trimmed by the supervisor 2026-12-14. Order: independent; last. Repo: yoke.
What exists (checked): sprint handoff N --to band:LN [--vendor V] --reviewer SEAT leases a manager from the pool, and Pool.Lease (pkg/agentpool/lease.go) tries warm seats, then candidates it may start. So the automatic route the owner asked for is built; it has not been used because the pool has no binding on the owner's machine.
Change, only what a test shows missing:
- A test that walks the whole route with a fake pool: handoff with no live session leases a warm seat; with none warm one is started; at the cap the refusal names the cap, the holders and the command that shows them; the card names the leased session; handback releases it. Fix what fails.
- An idle pool (no binding) on a handoff to a band is reported to the owner once as a decision through bashy approve request, with the command that adds a binding. It then shows on the decisions gauge (S875-2).
- One line in skill supervisor: never ask the owner to start a session; hand off to a band.
Left out: a pool view and a Lease control in the Steward window (a seats gauge can be one table entry later).
Acceptance: the test above; go test ./pkg/agentpool/... ./pkg/weave/ -run 'Pool|Lease'.
