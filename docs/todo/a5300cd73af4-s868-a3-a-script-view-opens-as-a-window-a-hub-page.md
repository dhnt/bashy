---
id: a5300cd73af4
kind: feature
title: S868-A3 a script view opens as a window, a hub page or an inline view
seq: 4405
status: done
priority: p1
labels:
    - ui
created: 2026-12-14T17:02:07.528161Z
assignee: codex-fb3415b3
sprint: 868
sprint_id: 38daaef1-733c-5785-9884-af39c685b295
sprint_title: 'Views on request: a generated view for every script'
closed: 2026-12-14T17:40:10.196876Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: the routes that open a tool's view (desktop window or file, bashy ui push to the hub page, the generic MCP view) take a tool name only.
Behavior: each route accepts a script view. The inline view calls the ui command itself with --json; there is no separate MCP tool. bashy ui push keeps its size limit and says how to narrow the script when the view is over it. No new hub route.
Depends on: S868-A1.
Verification: sandbox e2e with a fake vendor client and a fake hub: asked for sprint stories and shaping progress, the client makes one ui call, a page opens on each route, and no HTML appears in the model's output.
