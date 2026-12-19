---
id: f16ffb375d45
kind: feature
title: 'A3: the shape button shows the state (live, request, personal, disabled, unavailable)'
seq: 3987
status: todo
priority: p2
labels:
    - shapeware
    - yoke
    - ui
created: 2026-12-10T17:41:29.573069Z
sprint: 940
sprint_id: 01acdde2-7654-5573-8842-40fbf90c232a
sprint_title: 'Shapeware A/O/C: shape state for owner, member and visitor (CLI + button)'
depends:
    - 06f1d5d12738
---

Problem: the button looks the same for everyone and a visitor learns they cannot shape only at submit (plan R3). Behaviour: genie.js reads the A1 document and draws one variant of the Flow mark per state, never by colour alone (shape, label, tooltip); disabled points at the root page's button; unavailable shows reason and fix. Design set recorded in bashy/docs/software-shaping-design/. genie.js is a protected row: change it in yoke with its manifest entry. Verification: headless page test that the variant matches the document for each state; run on the gate host. Depends on A1, A2.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md
