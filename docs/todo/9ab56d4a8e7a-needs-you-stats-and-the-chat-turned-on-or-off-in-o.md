---
id: 9ab56d4a8e7a
kind: bug
title: Needs you, Stats and the chat turned on or off in one tab change the other open tabs too
seq: 1798146314
status: done
priority: p1
labels:
    - today
created: 2026-12-30T09:28:32.099266Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T12:25:13.616557Z
closed_by: claude-opus5.6
---

Owner, 30 Dec 2026: with Sprint, Team and another page open side by side, an action on the top bar of one tab also acts on the other tab. Reproduced live with two tabs: the setting is one value for the whole browser (localStorage) and page_links.js follows its storage event, so every open tab changes. The chat's open/closed state is shared the same way at the next load. Rule: each tab keeps its own choice, also after a reload and from page to page; a new tab starts with the last choice made anywhere.
