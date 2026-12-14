---
id: 43447e90dea2
kind: doc
title: 'S868-A5 kb page and skill line: show a person something with bashy ui'
seq: 4407
status: done
priority: p2
labels:
    - kb
created: 2026-12-14T17:02:08.667564Z
assignee: codex-fb3415b3
sprint: 868
sprint_id: 38daaef1-733c-5785-9884-af39c685b295
sprint_title: 'Views on request: a generated view for every script'
closed: 2026-12-14T17:40:18.376001Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: an assistant does not know the script view exists and writes HTML or pastes output.
Behavior: one kb page in the bashy defaults and one line in the bashy skill: to show a person something, write the script and call bashy ui; never hand-write HTML; save a view that is asked for again. Two worked examples: sprint stories with shaping progress; the machines with processor, memory and disk.
Depends on: S868-A1 to S868-A4.
Verification: bashy kb search finds the page from the words a person would use; both examples run as written in the sandbox.
