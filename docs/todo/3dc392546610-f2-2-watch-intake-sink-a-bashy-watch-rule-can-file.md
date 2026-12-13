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
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
---

Change: new sink type intake {kind, source, signature template, text template, app, untrusted}; external text fenced with textfence; preview prints the items it would file.
Acceptance: a poll rule over a fixture JSON files N items once, a rerun files none, a changed item bumps count; untrusted text never executed (test).
Design: docs/design-bashy-fabric.md
