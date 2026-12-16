---
id: 383af2c44881
kind: story
title: W3 Close what is done, and hold new starts when work outgrows delivery
seq: 4696
status: done
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T18:15:55.153885Z
assignee: pool-wgx757vwbszmsc3c
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
closed: 2026-12-16T19:25:32.157506Z
closed_by: pool-wgx757vwbszmsc3c
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:15:56.676285Z
prepared_digest: sha256:39a62dfa20e5982772b6e5f08b5b76f3f620334e7737ea44250077d2eed0266b
submitted_by: pool-wgx757vwbszmsc3c
submitted: 2026-12-16T19:18:31.026599Z
---

First iteration of 566ad7154d78 (second iteration stays in the backlog: the automatic pass, the holding list, the refill at the low mark).
Exists: 'sprint end' and 'sprint move'; the steward's duties (none tidies sprints); W1's marks query.
Build, as one steward duty: (1) a sprint whose stories are all done and merged is ended, by its manager or, with none, by the steward with the reason; (2) one mark and one trigger from the marks query: open stories in sprints above a setting (default ten days of closed-per-day), or work opened with nothing delivered over the window; (3) on either, the steward starts no new sprint and posts ONE item upward with the numbers and a proposed list (sprints to merge or park, stories to unsprint); it moves nothing itself; (4) the hourly line: open sprints, closed today, ready to close, mark or trigger raised.
Test: a finished sprint is closed with no person; the mark raises the hold and the one item; delivery that matches growth raises nothing.
