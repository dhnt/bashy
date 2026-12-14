---
id: 92a235a7f145
kind: feature
title: S868-A2 a script view answers the model with a receipt, not the data
seq: 4404
status: done
priority: p1
labels:
    - ui
created: 2026-12-14T17:02:06.821859Z
assignee: codex-fb3415b3
sprint: 868
sprint_id: 38daaef1-733c-5785-9884-af39c685b295
sprint_title: 'Views on request: a generated view for every script'
closed: 2026-12-14T17:40:05.709375Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: a view is for the person, yet the full data comes back through the model and is paid for in tokens.
Behavior: with a surface other than the terminal, the result of bashy ui for a script is one short text: where the page is (window opened, file path or hub view address) and each section title with its row count. The page loads the data itself. The story fixes the size limit and records it in the plan.
Depends on: S868-A1.
Verification: sandbox e2e with small and large fixtures; the result stays under the limit for both, and the page shows every row.
