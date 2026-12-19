---
id: ae0e653d0851
kind: bug
title: S933.2 the scorecard credits the manager that delivered when the reviewer takes the sprint back to end it
seq: 4879
status: todo
priority: p2
reporter: qiangli
created: 2026-12-19T08:14:18.780354Z
sprint: 933
sprint_id: bd0c2ec8-d93c-525f-b17a-e38709c424ad
sprint_title: 'Supervision from an interactive session: identity, lease, credit and the supervisor''s place in the chain'
points: 1
parent: 98feb7a7a2bb
---

Seen on Sprint 931 (2026-12-19): an agy manager delivered four stories and stopped without ending; the reviewer took the lease with `sprint take --force` and ended the sprint; the scorecard was recorded for the reviewer.

Root cause, read at yoke head (`pkg/weave/sprint_ladder_scorecard.go`, `sprintManagerName`): when the reviewer holds the lease, the delivery manager is found only by a thread entry "handoff to REVIEWER" written by the manager. A take-back leaves no such entry, so the reviewer is credited.

Wanted: when the reviewer holds the lease at end, the scorecard credits the last holder of the lease that is not the reviewer, however the lease came back (handoff or take). When there never was another holder, the reviewer is credited as today.

Contract first: one assertion per case on the chain-of-command surface (handed back; taken back; never handed off). Unit tests in `pkg/weave`.

Judge: independent review by the supervisor (it decides whose ladder record changes).
