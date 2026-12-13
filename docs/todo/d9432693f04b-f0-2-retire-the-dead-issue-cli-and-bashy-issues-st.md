---
id: d9432693f04b
kind: task
title: F0.2 retire the dead issue CLI and .bashy/issues store; keep 'bashy issue' as the todo alias
seq: 4222
status: todo
priority: p2
labels:
    - fabric
created: 2026-12-13T08:28:30.73111Z
sprint: 852
sprint_id: 83c14f05-b39b-5255-be42-ddd94bf2261e
sprint_title: 'Fabric foundations: bashy events, show REF, one ref scheme (F0+F1)'
---

Problem: issue.NewIssueCmd (writes .bashy/issues/) is mounted nowhere while 'bashy issue' already dispatches to todo; weave Register/issue.Weave comments still describe a separate register. Two registers confuse agents.
Acceptance: dead CLI and its store path removed or redirected; any existing .bashy/issues items listed with the one migration command to bring them into the todo store; comments updated; issue alias behaviour unchanged (test).
Design: docs/design-bashy-fabric.md
