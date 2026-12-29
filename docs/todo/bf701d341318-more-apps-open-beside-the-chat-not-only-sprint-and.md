---
id: bf701d341318
kind: feature
title: More apps open beside the chat, not only Sprint and Team
seq: 1798146281
status: todo
priority: p2
labels:
    - today
created: 2026-12-29T22:22:18.586317Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

Owner, 29 Dec: a limit of the first version (Sprint 1003), fine for now. Today only Sprint and Team may be held in the pane (todayPageFrames in yoke pkg/webconsole/today_frame.go, data-beside in embed.go); other apps open as their own page. Candidates: Inbox, Messages, Accounts (the console's own pages), then Files, Meet, Terminal. Form and Session refuse to be framed (frame-ancestors none). Each app added widens a security rule, so it needs a security review and TestTodayFeedGainsNothingFromFrames must cover it. A link inside a framed app to a page the pane may not hold must open as its own page. Accept: the added apps open beside the chat with the conversation kept; the others still open as their own page.
