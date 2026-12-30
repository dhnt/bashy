---
id: 044a760d103c
kind: bug
title: 'Chat start: a slow first helper build holds the pool lock, a second start fails instead of waiting'
seq: 1798146326
status: todo
priority: p2
labels:
    - today
created: 2026-12-30T11:59:40.422071Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Found in review of the first-chat repair. The preparation runs inside the pool lock; while a first build takes longer than 30 s, a second agent start ends with the lock timeout. A retry works. Wanted: prepare before taking the lock.
