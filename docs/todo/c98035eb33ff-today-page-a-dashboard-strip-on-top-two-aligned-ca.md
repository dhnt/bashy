---
id: c98035eb33ff
kind: enhancement
title: 'Today page: a dashboard strip on top, two aligned cards, no redundant menu'
seq: 1798146144
status: done
priority: p1
labels:
    - today
created: 2026-12-27T09:09:02.933546Z
assignee: claude-opus5.6
closed: 2026-12-27T11:27:25.326482Z
---

Owner, 2026-12-27: the status line is shown twice; keep it once, always, as the header of Today and on the cloud page; not only machine readings but sprints, todos and later others (Today is the dashboard of dhnt.io for the person); give it style; line up the Today and Chat panes, title and close button in the top bar, the agent choice inside the content; remove the redundant ... menu.

Prior art: inside bashy, stats.js (gauges for the sprint page) stays as is, today.stats already reaches the local page, the stream and the cloud page, so the strip draws that text and no record changes. Outside, stat tiles with a thin meter and a sticky pane title are common practice; no library taken. Pitfalls: the text can come from another computer, so it is set as text only and links come only from the page's own list, never from the text.

Contract: today-chat A-154 and new A-161 to A-163.
