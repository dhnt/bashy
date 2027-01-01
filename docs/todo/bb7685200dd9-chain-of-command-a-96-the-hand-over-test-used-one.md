---
id: bb7685200dd9
kind: test
title: 'chain-of-command A-96: the hand-over test used one member as manager and as reviewer'
seq: 1798146447
status: todo
priority: p1
reporter: claude-opus5.6
created: 2027-01-01T07:06:49.483381Z
---

Root cause (found 2026-12-31): yoke ab797ae6 made a hand-over to band:L4 leave out the member who is named as reviewer, so nobody checks their own work. TestSprintBandHandoffPTY used one member, "fixture", as the pool's only manager and as reviewer, and got "no independent manager is available". Repeatable: 713779ac fails 2 of 2, 7775a380 passes 2 of 2.
Class: test defect. The refusal is intended. No product code changes.
Fix: the test uses a second member as owner and reviewer, and now also checks that the same member as manager and reviewer is refused and that the refusal changes nothing in the pool.
Done: the test and rule A-96 of the chain-of-command judge pass on the merged commit.
