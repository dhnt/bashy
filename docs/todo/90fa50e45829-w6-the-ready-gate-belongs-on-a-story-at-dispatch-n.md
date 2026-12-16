---
id: 90fa50e45829
kind: bug
title: W6 The ready gate belongs on a story at dispatch, not on taking or starting the sprint
seq: 4706
status: ready
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T21:04:05.370705Z
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
prepared_by: claude-fable5.2
prepared: 2026-12-16T21:04:05.748853Z
prepared_digest: sha256:f715240c3cb0b504c01bd6b39769809a9e02f9c8bbbc9c0fde3d1463149156a1
---

Owner question 2026-12-16 on a report from another agent: is the design a flaw? Yes, in where the gate sits.

Evidence: Sprint 910's card, 17:49Z: a manager's normal take was refused on seven unprepared inherited stories; after it prepared one story (3dcc085216c6, read back ready) the take was still refused on the other six, so it got no lease, could not work the ready story, and the sprint sat until parked.

Root cause: Sprint 908 put the ready check on 'sprint take' and 'sprint start' for the WHOLE sprint as well as on 'sprint claim' and 'sprint assign' for a story. Preparing is the manager's first step (step 1 of docs/workflow-chain-of-command.md), so the gate locks out the one who is meant to prepare, and one unprepared story blocks every ready one.

Fix, smallest:
1. 'sprint take' and 'sprint start' never refuse for unprepared stories; they print the count and the prepare command.
2. The gate stays where work is handed out: 'sprint claim', 'sprint assign', and a handoff that dispatches a worker, per story. A ready story in a sprint with unprepared siblings can be dispatched.
3. The refusal names the story and the fix as written ('bashy todo prepare ID').
4. Spec first: the rule and these cases go into the contract for the sprint surface before code.

Test: a sprint with one ready and two todo stories is taken and started; the ready story is claimed; a todo story is refused with the fix; after prepare it is claimed.
