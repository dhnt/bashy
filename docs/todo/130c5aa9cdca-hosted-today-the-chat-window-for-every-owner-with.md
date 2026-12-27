---
id: 130c5aa9cdca
kind: feature
title: 'Hosted Today: the chat window for every owner, with a satellite or only a paired outpost'
seq: 1798146057
status: done
priority: p1
labels:
    - today
created: 2026-12-25T20:34:39.509249Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Today: a steady page, live updates, and chat on the hosted page for every owner'
closed: 2026-12-25T23:10:56.397544Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-25T22:14:11.836202Z
---

Owner, 2026-12-25: the chat window is missing on the cloud version; add it for all users, whether or not they have a satellite, including those with only registered or paired outposts.

Known: the local chat handler (yoke pkg/webconsole/today_chat.go) refuses every request that arrives through a relay, on purpose. That rule stays.

Decided shape: the hosted page asks the person's own computer to run the existing chat commands (bashy meet dm assistant send and read), over the route it already uses for Today, through a satellite or as a paired outpost. History stays on the person's computer; no chat text is stored or logged on the hosted side. When every computer is offline the unsent text stays in that browser and is sent once when one is back. The same chat part as the local page, not a second one.

The rule, the fourteen cases and what not to build are in docs/sprint-986-master-execution-plan.md, story 3. Contract first (shapeware/today-chat). Prior art and pitfalls are written here before coding. Judged by the supervisor before anything reaches a shared branch.
