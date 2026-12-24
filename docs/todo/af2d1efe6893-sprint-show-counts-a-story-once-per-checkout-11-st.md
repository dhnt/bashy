---
id: af2d1efe6893
kind: bug
title: 'sprint show counts a story once per checkout: 11 stories shown as 25'
seq: 5186
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T08:08:11.101748Z
---

Seen 2026-12-24 on the release sprint: `bashy sprint show` listed the same story ID two or three times and gave "0/25 stories closed"; there are 11 distinct stories. The owner read the number and asked why the release needs so many. At least one duplicate comes from an agent's second clone of the umbrella, which carries the same docs/todo file.
Fix: count and list a story once per story ID across checkouts of the same repository; if two copies differ in status, show the newest and say so. Test: two clones with the same store give one row and a count of one. Related: b046031f.
