---
id: 9268acdca673
kind: bug
title: A page beside the chat shows a second copyright footer
seq: 1798146316
status: done
priority: p2
labels:
    - today
created: 2026-12-30T09:50:33.509711Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T12:25:17.266185Z
closed_by: claude-opus5.6
---

Owner, 30 Dec 2026: 'a minor bug. team/sprint both have an extra copyright footer.' Cause: today_chat.js hides only the header (#bar) of a page held beside the chat; its footer (#app-foot) stays, and the page around it has its own.
