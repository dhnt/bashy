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
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
---

Change: new sink type intake {kind, source, signature template, text template, app, untrusted}; external text fenced with textfence; preview prints the items it would file.
Acceptance: a poll rule over a fixture JSON files N items once, a rerun files none, a changed item bumps count; untrusted text never executed (test).
Design: docs/design-bashy-fabric.md
