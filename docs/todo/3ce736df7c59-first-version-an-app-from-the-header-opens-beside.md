---
id: 3ce736df7c59
kind: feature
title: 'First version: an app from the header opens beside the chat'
seq: 1798146261
status: done
priority: p2
labels:
    - today
created: 2026-12-29T14:06:22.340702Z
assignee: claude-opus5.6
sprint: 1003
sprint_id: cbd8e39b-c382-5beb-a1d2-c71fc3df529c
sprint_title: One Meet page with any app beside it
closed: 2026-12-30T03:22:24.02929Z
closed_by: claude-opus5.6
---

Owner, 2026-12-29: KISS, first version as soon as possible, then improve. Reuse the two panes Today has (contract today-chat A-65). On Today, a click on an app in the header shows that page in the left pane, without its own header; the chat, its terminal and unsent words stay as they are. Today brings the feed back. Closing one side makes the other full, as now. The chosen app is kept on reload. A link in the app that opens a chat opens it in the chat. On a narrow screen the links work as before. Not in this version: one Meet page, starred and recent apps, new small layouts, the assistant knowing what is open, embedded views; see docs/plan-meet-one-room.md. Accept: contract today-chat first; a browser test covers the above; screenshots for the owner.
