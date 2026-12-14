---
id: f3372a2d8603
kind: feature
title: A session with no progress is marked stalled, lights a warning and wakes the supervisor
seq: 4454
status: todo
priority: p1
created: 2026-12-14T23:16:23.595996Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
---

Order: third; independent. Repos: yoke (pkg/board sessions panel, pkg/room), the Steward app.
Found 2026-12-14: a manager stopped on Sprint 874 and nobody saw it for 40 minutes. Sprint 874 made a recorded blocker reach the supervisor; this covers the silent case, including a steer typed into a session's input box and never submitted.
Check first what exists: last_progress on the sessions panel (Sprint 874), the blocked-or-stale-runs warning light, bashy agents health and overrun states, weave liveness.
Change: a session assigned to a sprint whose last progress is older than a threshold (default 10 minutes, one setting) has state stalled, with the age. Progress means a thread event, a commit in its workspace or output on its console capture, whichever is newest. The sessions list marks it, the warning light counts it, and the reserved reviewer of that sprint is woken once per stall with the session id and the command to look (bashy chat attach ID). sprint wait --for accepts stalled. An unsent steer is reported as its own reason when the console capture shows text in the input box and no turn started.
Acceptance: pkg/board tests with a fake clock: stalled after the threshold, cleared on progress, one wake per stall; a wait test for stalled. No real-agent run needed.
