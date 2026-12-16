---
id: 01a27d84-be92-7b2f-94fd-ba6b4730afdd
seq: 42
form: page
type: runbook
title: 'Conduct a sprint so it closes in minutes: the reference loop and the anatomy of a brief'
description: 'The reference loop for a steward or sprint manager, read from five sprints that closed in 9 to 49 minutes on 2026-12-15 — WHEN you are about to dispatch, review or close a sprint, or a sprint is slow: prepare before start, one worker for a small sprint, a brief that carries the decisions, claim in 5 minutes or replace, review on submit, fix small defects on top, accept push pin and end in one pass; targets per step and the three hourly numbers (keywords: conduct, handoff brief, prepare, review on submit, stall, yardstick)'
status: candidate
source:
    tool: claude-fable5.2
created: "2026-12-16T06:23:01Z"
---

Reference: docs/reference-conducting-model-2026-12-15.md.

The loop: (1) one request, one small sprint of one or two stories, goal and automated acceptance written first; (2) read and prepare it before starting: plan section, code, what exists, who else is in the tree; (3) one worker takes a small sprint whole, no manager in between; (4) the brief carries everything; (5) claim within 5 minutes or replace the worker; (6) review starts when the story is submitted, by whoever conducts: read the assertions, run vet and the story's tests; (7) a defect smaller than the trip back is fixed on top by the reviewer; (8) accept, push, pin and end in one pass; (9) start the next while one is in review, never more than can be reviewed.

A brief has these parts and nothing else: what in one sentence; where the request is written; the story id; where to look (files); exactly what to build (the cases); hard limits; just enough (reuse what); a decision made in advance for the likely surprise; the commits to start from; what to push and what not; how to commit; who else is in the tree. About 1,500 characters. No general warnings.

Targets: start to handoff under 5 min; handoff to claim under 5; a story about 30 min; submit to accept under 10; accept to merged and ended in the same pass. Report hourly: stories closed, oldest unreviewed submission, oldest unanswered question.
