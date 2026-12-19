---
id: ae0e653d0851
kind: bug
title: S933.2 the scorecard credits the manager that delivered when the reviewer takes the sprint back to end it
seq: 4879
status: done
priority: p2
reporter: qiangli
created: 2026-12-19T08:14:18.780354Z
assignee: muse-spark1.3
sprint: 935
sprint_id: 4d259b38-a49d-5c55-aaad-518cd9b56eda
sprint_title: Supervision credit and chain, and GLM-5.4 for zcode
points: 1
closed: 2026-12-19T16:30:41.238145Z
closed_by: muse-spark1.3
submitted_by: muse-spark1.3
submitted: 2026-12-19T16:04:46.503641Z
parent: 98feb7a7a2bb
---

Seen on Sprint 931 (2026-12-19): an agy manager delivered four stories and stopped without ending; the reviewer took the lease with `sprint take --force` and ended the sprint; the scorecard was recorded for the reviewer.

Root cause, read at yoke head (`pkg/weave/sprint_ladder_scorecard.go`, `sprintManagerName`): when the reviewer holds the lease, the delivery manager is found only by a thread entry "handoff to REVIEWER" written by the manager. A take-back leaves no such entry, so the reviewer is credited.

Wanted: when the reviewer holds the lease at end, the scorecard credits the last holder of the lease that is not the reviewer, however the lease came back (handoff or take). When there never was another holder, the reviewer is credited as today.

Contract first: one assertion per case on the chain-of-command surface (handed back; taken back; never handed off). Unit tests in `pkg/weave`.

Judge: independent review by the supervisor (it decides whose ladder record changes).
