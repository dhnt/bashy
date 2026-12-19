---
id: 96b8616f9caf
kind: feature
title: 'A2: bashy shape state --json, the /_shape/ endpoint and the page link'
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

Behaviour: bashy shape state [--app A | --url U] --json prints the A1 document (MCP comes with the verb); the console serves it beside the /_shape/ assets for the caller's facet; injectGenie adds one <link rel> naming it. An error names the cause and the next command. Verification: verb test against a running starter per facet; the link is present on an injected page. Depends on A1.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md
