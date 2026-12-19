---
id: 98feb7a7a2bb
kind: bug
title: 'Sprint supervision from an interactive session: findings from Sprints 931 close and 932'
seq: 4877
status: todo
priority: p2
created: 2026-12-19T06:06:06.816248Z
---

Grouped findings from closing Sprint 931 and supervising Sprint 932 on 2026-12-19 (supervisor in an interactive session, pool manager of another vendor). Each needs inspection before it becomes a story; nothing here is built on one sighting except where marked.

1. The supervisor's own `sprint handoff` and `sprint end` are logged "detected bypass: ... without the lease token". `sprint take --owner NAME` in an interactive session prints no token and sets none in the environment; the only route found was reading the lease token file from the sprint store by hand. Seen on 931 (end) and 932 (handoff). Expected: the session that took the lease can use it, or the error names the command that loads the token.
2. Ending a sprint after taking it back credits the manager scorecard to the taker. Sprint 931's scorecard was recorded for the supervisor, not for the manager that delivered it.
3. `sprint comment N TEXT` from a session that is not the lease holder is recorded under the lease holder's name. The supervisor's review note on 932 reads as written by the manager's seat.
4. The reviewed cost is not carried by the handoff. The brief said a 45-minute box and a 1h30m hard stop; the manager started a 2-hour box. The installed release has no `sprint supervise --max`; check again once the Sprint 929 flags ship.
5. A plan that says "tests decide, no review" still met the board's review requirement: `sprint accept` was refused twice, the automatic reviewer assignment failed ("no probe"), and the manager accepted by override. The supervisor should have recorded the waiver before handoff (`bashy sprint directive add N REASON --by operator --preapprove no-review:STORY`); the supervisor skill does not say so, and the refusal did not name it.
6. `sprint end` without `--gate` ends as "NO GATE RAN — the stop is unverified" although both story tests passed on the gate host minutes before. The brief did not name the end gate; the reviewed spec's test command should become the end gate without the manager retyping it.

Measured for the record: Sprint 932, two one-point stories, 30 minutes from start to end (16 minutes to both submissions), against 45 expected.
