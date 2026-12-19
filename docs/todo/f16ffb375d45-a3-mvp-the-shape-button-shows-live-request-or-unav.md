---
id: f16ffb375d45
kind: feature
title: 'A3 (MVP): the shape button shows live, request or unavailable'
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

Problem: the button looks the same for everyone; a visitor learns they cannot shape only at submit (plan R3).
MVP behaviour: genie.js fetches the A2 endpoint and sets the button's label and tooltip per state (live: 'Shape'; request: 'Request a change', the owner approves; unavailable: the reason and fix), not by colour alone. Reuse the existing Flow mark; no new design set. genie.js is a protected row: change it in yoke with its manifest entry.
Out of MVP (backlog): new mark variants, disabled pointing at the root page.
Verification: headless page test that the label matches the document for each of the three states. Depends on A1, A2.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md (R2/R3), MVP cut 2026-12-19 for A/O/C, Sprint 940.
