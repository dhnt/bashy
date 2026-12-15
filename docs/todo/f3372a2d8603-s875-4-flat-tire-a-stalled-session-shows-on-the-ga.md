---
id: f3372a2d8603
kind: feature
title: 'S875-4 Flat tire: a stalled session shows on the gauge and wakes the supervisor; odometer as an entry'
seq: 4454
status: done
priority: p1
created: 2026-12-14T23:16:23.595996Z
assignee: codex-18e8febc
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
closed: 2026-12-15T00:20:39.815535Z
closed_by: claude-fable5.2
---

Trimmed by the supervisor 2026-12-14. Order: after S875-1; parallel with 2 and 3. Repo: yoke (pkg/board, pkg/weave).
Found on Sprint 874: a stopped manager went unseen for 40 minutes. A recorded blocker now reaches the supervisor (Sprint 874); this is the silent case.
Check first: last_progress on the sessions panel, bashy agents health and overrun, sprint wait --for (now a comma list with blocked).
Change:
- A session assigned to a sprint whose newest progress (thread event, commit in its workspace, console output) is older than a threshold (default 10 minutes, one setting) has state stalled with its age on the sessions panel.
- The reserved reviewer of that sprint is woken once per stall, with the session id and the command to look; sprint wait --for accepts stalled.
- Two entries in the gauge table: flat-tire (count of stalled sessions, alert above zero, detail = the sessions list) and odometer (stories closed today, model cost today in the text, from the trip data Sprint 874 already serves).
Left out, in the backlog todo: an unsent steer as its own reason, estimate against elapsed, check engine, service due, the trip log.
Acceptance: pkg/board tests with a fake clock: stalled after the threshold, cleared on progress, one wake per stall; a wait test for stalled; evaluator tests for the two entries. No real-agent run.
