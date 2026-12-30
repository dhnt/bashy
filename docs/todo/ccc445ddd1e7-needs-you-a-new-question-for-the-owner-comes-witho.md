---
id: ccc445ddd1e7
kind: bug
title: 'Needs you: a new question for the owner comes without any alert'
seq: 1798146320
status: todo
priority: p1
labels:
    - today
created: 2026-12-30T10:39:22.138179Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Owner, 2026-12-30: the question was shown in Needs you, 'just the notification is silent'. Wanted: when a question lands at the owner, one alert they notice (sound or banner) on the surface they use; no alert for items that wait at an agent. First find which surface was meant and whether an alert exists there and is broken, or was never built. Related: 77b9b977826d, f6075e9f9e3d, 1006 (installed app).

Code to start from: bashy internal/membernotify (routes for phone push, desktop, web; from f6075e9f9e3d, done 2026-12-02). So first find out whether a route is configured for the owner and whether a pending approval reaches it.

Owner, 2026-12-30: on the phone, only the chat window visible, no sound. So the surface is the phone chat. Wanted there: (1) a new question shows inside the open chat, with its answer buttons, not only on the Needs you page; (2) a sound or phone alert when it arrives, also when the page is in the background. Check first what a phone browser allows without the installed app (sound after a first tap; push needs the installed page on iPhone) and what the merged install work of Sprint 1006 already gives.

Owner, 2026-12-30: add missing features only when they are simple; do not spend much time or money on them. A larger gap: use what exists, write one line about it, go on. Here: the question inside the open chat with a sound; no push service now.
