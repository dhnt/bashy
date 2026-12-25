---
id: 7e867a5ea019
kind: bug
title: Team page and team show say 'working' for a member whose plan limit is used up
seq: 1798146041
status: done
priority: p1
labels:
    - team
reporter: claude-opus5.6
created: 2026-12-25T06:40:28.60263Z
assignee: claude-opus5.6
sprint: 975
sprint_id: 36a98cfc-3c02-53f6-9130-9dbccfa86bb2
sprint_title: 'Team A: named members, default team and member lease'
closed: 2026-12-25T07:07:34.588735Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T07:07:33.757026Z
---

Seen 2026-12-24: a leased member stopped after two minutes with "Usage limit reached"; `chat sessions` said "stopped (limit)" with the reset time, but `team show` and the Team page went on saying "leased as worker" with the task, and nobody told the manager. Fifteen minutes were lost.
Done when: the team record carries the stopped state the session list already has; the Team page says in plain words "stopped: the plan's limit is used up until 00:02"; the one who started the member gets one message.
