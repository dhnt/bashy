---
id: d2c4f8d8f700
kind: bug
title: On a phone the chat icon on Team and Sprint seems to do nothing, and there is no way back to that page
seq: 1798146312
status: done
priority: p1
labels:
    - today
created: 2026-12-30T08:36:17.813959Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T09:44:52.546435Z
closed_by: claude-opus5.6
---

Owner, 30 Dec 2026, on the real phone. Root cause, measured at 390x844: the icon opens Today with only the chat, but the chat starts at 731 of 844 px, below Needs you and the stats; its only button is Show today, which leads to Today and not back. Fix: move the screen to the chat, and the button names the page asked from and goes back to it.
