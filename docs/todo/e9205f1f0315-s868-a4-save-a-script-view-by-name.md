---
id: e9205f1f0315
kind: feature
title: S868-A4 save a script view by name
seq: 4406
status: done
priority: p2
labels:
    - ui
created: 2026-12-14T17:02:08.125363Z
assignee: codex-fb3415b3
sprint: 868
sprint_id: 38daaef1-733c-5785-9884-af39c685b295
sprint_title: 'Views on request: a generated view for every script'
closed: 2026-12-14T17:40:14.27565Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: an ad hoc view that proves useful has to be written again by the model each time.
Behavior: bashy ui save NAME -c 'SCRIPT' registers the script as a command in the existing registry. bashy ui NAME, bashy ui shape NAME (with undo) and bashy ui push NAME then work as for any tool, and a refresh reruns the script with no model turn. A name that is taken is refused with the command that shows the existing one.
Depends on: S868-A1.
Verification: sandbox e2e: save, render by name, shape and undo, push; no script text after the save.
