---
id: 3dc392546610
kind: task
title: 'F2.2 watch intake sink: a bashy watch rule can file items through issue.File (preview by default, --apply arms it)'
seq: 4226
status: todo
priority: p1
labels:
    - fabric
created: 2026-12-13T08:28:34.85075Z
sprint: 853
sprint_id: f31ec473-8a96-53ff-9576-835d9c8f3f53
sprint_title: 'Sources: declared intake, one item writer (F2)'
---

Change: new sink type intake {kind, source, signature template, text template, app, untrusted}; external text fenced with textfence; preview prints the items it would file.
Acceptance: a poll rule over a fixture JSON files N items once, a rerun files none, a changed item bumps count; untrusted text never executed (test).
Design: docs/design-bashy-fabric.md
