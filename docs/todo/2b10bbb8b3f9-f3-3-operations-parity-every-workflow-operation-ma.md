---
id: 2b10bbb8b3f9
kind: task
title: 'F3.3 operations parity: every workflow operation maps to a command; kb page plus a test that each listed command resolves'
seq: 4231
status: todo
priority: p2
labels:
    - fabric
created: 2026-12-13T08:28:38.586632Z
sprint: 854
sprint_id: d32efa4a-aa2d-5013-9c42-aff01573fc1c
sprint_title: 'Issue flow: stages, trace, ETA, parity, minimal view (F3)'
---

Operations: report, queue, triage, decide, hand off, assign, approve, verify, release, close, reopen, declare a source. Gaps go to their owners (e.g. S851.3 hand-off, a98981a3 feedback --json).
Acceptance: kb page issue-workflow-by-command; test fails when a listed command is missing.
Design: docs/design-bashy-fabric.md
