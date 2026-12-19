---
id: f5bc9d1cfb4d
kind: task
title: 'Gate host: the Bashy-Merge-Gate scheduled task (mergegate poll every five minutes) was installed by hand on 12-14; put its setup in a dag.md target so the host can be rebuilt'
seq: 4442
status: done
priority: p2
created: 2026-12-14T21:36:30.122243Z
assignee: codex-96cdc2ef
sprint: 850
sprint_id: b3097b4a-b0a6-59e5-ba79-c963a92a0639
sprint_title: 'The Independence Day: dhnt/bashy as a closed system that builds itself and creates and shapes apps with no external tool, package, module or source'
closed: 2026-12-19T03:07:54.016296Z
closed_by: codex-96cdc2ef
submitted_by: codex-96cdc2ef
submitted: 2026-12-19T02:43:57.499793Z
---

From the Sprint 850 ID.11 review. The per-merge contained gate now depends on host state no script records: the task definition, the runner PATH holding one verified bashy, GitHub status posting off. One target that installs and verifies it (role-named host from private config), and a check that the ledger advanced in the last day. Also: status posting is off, so a red merge is visible only in the ledger; decide where a red verdict is reported.
