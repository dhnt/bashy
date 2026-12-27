---
id: 234bf3e31913
kind: test
title: 'TestOptionalExtGroupSIGKILLKillsStub fails on a busy machine: its 5 second start limit is too short'
seq: 1798146094
status: todo
priority: p2
created: 2026-12-26T18:24:27.163574Z
---

Cause: the test gives a freshly started bashy 5 seconds until its stub publishes a PID. Alone the whole test takes 5 to 9 seconds; with eight copies at once it fails 8 of 8, on main b49c7dba022f as well. Not a product defect. Fix: wait for the PID with a generous limit, such as 30 seconds; what is judged is the kill, not the start.
