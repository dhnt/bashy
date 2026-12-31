---
id: de0648f8ed94
kind: bug
title: 'Team page: the chat link opens a member''s newest one-shot, so the person cannot write to it'
seq: 1798146418
status: todo
priority: p1
created: 2026-12-31T09:25:19.007239Z
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
---

Owner report 2026-12-31: no way to chat with the personal assistant or the steward from the Team page. Causes, proven on the live team: (1) GroupWork chose the most recently joined session; the turn that answers the person is a newer one-shot, so the link opened a window without a message box. (2) The background steward holds its seat under an episode name; the page knew it only as an agent outside the team and gave it no chat link (also c6da00c708d7). (3) A phone gets the member link, which did not match a window the member opened itself. Fix: yoke branch chat-main-window. Related: the alert 'needs a sign-in' for the assistant was a misread normal prompt and is already repaired in rc.69-dev.
