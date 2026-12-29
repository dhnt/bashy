---
id: 26759ac25a78
kind: bug
title: 'Sprint board: a sprint''s manager link opens the chat of the manager that runs now'
seq: 1798146237
status: done
priority: p1
labels:
    - today
created: 2026-12-29T08:43:55.951255Z
assignee: claude-opus5.6
sprint: 999
sprint_id: 511dd2e7-adb5-572a-8fb3-2d5b9600fcf4
sprint_title: Today chat fixes and the Team page
closed: 2026-12-29T08:44:20.279371Z
closed_by: claude-opus5.6
---

Owner, 2026-12-28: the link always started a new chat although the sprint had a live manager.
Accept: with a live manager the link opens that chat; a sprint without a manager says so, and no new chat starts under an old name.
Delivered 2026-12-28: yoke eda587832999, bashy fcbf74e03. Checks: today-chat A-172 to A-174.
