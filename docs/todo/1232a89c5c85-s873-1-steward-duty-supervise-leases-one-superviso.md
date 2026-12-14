---
id: 1232a89c5c85
kind: feature
title: S873.1 steward duty supervise leases one supervisor per runnable item
seq: 4438
status: done
priority: p1
created: 2026-12-14T18:46:49.946806Z
assignee: codex-3f22cd15
sprint: 873
sprint_id: 15bf550b-bda7-520a-8284-e191c391561a
sprint_title: 'The steward runs the supervisor loop: no person starts any agent'
closed: 2026-12-14T19:50:29.530587Z
closed_by: claude-opus5.5
---

Plan: docs/plan-steward-supervisor-duty.md. A steward duty beside wakeup, health, temp-prune, tool-upgrade and resource-alarm. On its tick it picks backlog sprints or todos the owner said go to, or that the approval chain's default rules allow, and leases one supervisor seat per item from the pool (Sprint 870) within the caps. A sprint with no go is untouched. Depends on Sprint 870 and todo cfe6e0ce. Tests with fake agents and a fake owner.
