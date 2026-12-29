---
id: 0f698f188df8
kind: feature
title: 'Stats bar on top: hide it, and open a full view of it'
seq: 1798146284
status: todo
priority: p2
labels:
    - today
created: 2026-12-29T22:22:19.590524Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

Owner, 29 Dec: the bar with agents, sprints, todos, machines, CPU, memory and disk on Today can be hidden, and has a fuller view or a link to one. That full view is the UI for bashy otel / dashboard. Small and full are two sizes of one view (plan: two sizes, one page). Look first at what exists: bashy otel, bashy dashboard, the bashy-pulse and bashy-stats parts, the otel-stack service. The part is built once and draws a record a CLI verb returns with --json. Accept: the bar can be hidden and brought back, and the choice is kept; one click opens the full view, beside the chat or as its own page; a warning such as a full disk still reaches the person while the bar is hidden.
