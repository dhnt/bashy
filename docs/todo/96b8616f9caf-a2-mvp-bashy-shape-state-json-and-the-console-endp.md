---
id: 96b8616f9caf
kind: feature
title: 'A2 (MVP): bashy shape state --json and the console endpoint'
seq: 3986
status: todo
priority: p2
labels:
    - shapeware
    - bashy
    - yoke
created: 2026-12-10T17:41:28.688944Z
sprint: 940
sprint_id: 01acdde2-7654-5573-8842-40fbf90c232a
sprint_title: 'Shapeware A/O/C: shape state for owner, member and visitor (CLI + button)'
depends:
    - 06f1d5d12738
---

Behaviour: bashy shape state APP [--user P] --json prints the A1 document (MCP comes with the verb); the app console serves the same document for the caller's facet at one fixed path under /_shape/ for the button to read. An error names the cause and the next command.
Out of MVP (backlog): --url for third-party pages, the <link rel> injected by injectGenie.
Verification: verb test against a running starter per facet; endpoint returns the same document as the verb. Depends on A1.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md (R2/R3), MVP cut 2026-12-19 for A/O/C, Sprint 940.
