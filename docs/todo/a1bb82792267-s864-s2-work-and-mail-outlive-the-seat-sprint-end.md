---
id: a1bb82792267
kind: enhancement
title: 'S864 S2 Work and mail outlive the seat: sprint end records a successor; mb send to a retired seat forwards or fails with the fix'
seq: 4379
status: done
priority: p1
created: 2026-12-14T12:39:53.841509Z
assignee: codex-11edd02d
sprint: 864
sprint_id: d94163af-a8fc-52b1-bacd-8629387ee3aa
sprint_title: No false bypasses; work and mail outlive the seat
closed: 2026-12-14T13:48:21.224473Z
closed_by: codex-11edd02d
---

Spec: docs/sprint-864-master-execution-plan.md S2 (MVP of backlog todo 8d5255d3). 1) sprint end records a successor (board owner by default, or --successor NAME validated against bashy agent list); open follow-ups listed at end get it as owner; thread records it. 2) bashy mb send <seat> whose sprint ended: deliver to the successor and print 'forwarded to <successor>: seat <seat> retired with sprint #N'; no successor: exit non-zero with the fix (bashy mb send <board owner> or bashy ask), never a silent queue. Live seats unchanged. Tests: forward, refuse with fix, live seat unchanged, unknown --successor refused with fix; each failing without the change. Targeted tests only (pkg/weave and the mb package). No VMs or containers on the dev box. Out of scope: regression triage routing, unread escalation, hub chat/meet.
