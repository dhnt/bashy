---
id: 85a1b1c696d7
kind: story
title: 'W2 The steward acts on a stall: tell, nudge, reap and park'
seq: 4695
status: done
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T18:15:54.571895Z
assignee: pool-wgx757vwbszmsc3c
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
closed: 2026-12-16T18:57:57.542913Z
closed_by: pool-wgx757vwbszmsc3c
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:15:56.17729Z
prepared_digest: sha256:85248fa3df791f961b7ae67b4c7d64b93662d3a0f3336d87258c25a71412527c
submitted_by: pool-wgx757vwbszmsc3c
submitted: 2026-12-16T18:38:07.343455Z
---

First iteration of 74c3aa3d3254 (second iteration stays in the backlog: review as new and re-dispatch, budgets in tokens and money, automatic extension).
Exists: the manager's ladder over its workers; the stall times resolver; the steward FLAGS a stall on the card and does nothing; the sprint box and 'sprint extend'; 'sprint abort' parks a sprint.
Build, as one steward duty on its schedule, using W1's progress: (1) a stalled worker: tell its manager on the card and by message; (2) a stalled manager: one nudge; (3) no response within the interval, or a manager that did not act on (1): REAP: wait for a merge, push or gate run in flight; push each worker's branch or save its patch; stop the processes; release seats and claims; park the sprint with a card note of what was done, submitted and saved; one line to the level above; (4) a sprint past its box with no 'sprint extend' on record is treated as stalled; (5) the hourly line: stalls found, acted on, reaped.
Test: a stalled worker is reported; an unresponsive manager's sprint is reaped with branches saved and parked; a reap waits for a merge in flight; a sprint past its box with an extension on record is left alone; a producing seat is untouched.
