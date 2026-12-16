---
id: a64dc1437815
kind: story
title: W1 Real progress and one numbers query
seq: 4694
status: done
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T18:15:54.032359Z
assignee: pool-wgx757vwbszmsc3c
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
closed: 2026-12-16T18:44:48.161317Z
closed_by: pool-wgx757vwbszmsc3c
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:15:55.656492Z
prepared_digest: sha256:0fe1e75baa91d74e14e711d2168b937e400d39c46d53ab8b05b63bb7288e7dcd
submitted_by: pool-wgx757vwbszmsc3c
submitted: 2026-12-16T18:27:54.52445Z
---

First iteration of 5fb03ac38bfc (which stays in the backlog as the second iteration).
Exists: 'bashy agent' with last_progress, age, health per seat; today a lease heartbeat counts as progress, so a seat idle for an hour reads healthy. 'bashy otel query durations' and 'holds' work.
Build: (1) last progress in 'bashy agent' is the last OUTPUT: a changed file in the seat's workspace, a commit, a submission, a note or an answer, with its kind; a heartbeat alone reads 'alive, not producing'; every leased seat has a row. (2) one query, 'bashy otel query marks --window 1d|7d --json': delivered (feature stories accepted and merged), opened, closed, open in sprints, open sprints, closed per day, the oldest submitted story's age; from the board's events, falling back to the board files and saying so.
Test: against a recorded board the query equals a hand count; a stand-in seat that only heartbeats reads not producing; one that writes a file reads producing.
