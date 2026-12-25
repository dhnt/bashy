---
id: be6f56a2d038
kind: bug
title: A manager's sprint seat lapses while the manager is working, and then its team members cannot be started
seq: 1798146036
status: todo
priority: p2
labels:
    - team
reporter: claude-opus5.6
created: 2026-12-25T06:28:54.079178Z
---

Seen in Sprints 975, 976 and 982: the seat goes stale after some minutes without a sprint command, although the manager session is alive and busy. `fleet pool lease` was then refused, even with one live seat, until every lapsed seat was taken again.
Done when: a live session of the holder keeps its seats fresh, and one live seat is enough for a lease.
