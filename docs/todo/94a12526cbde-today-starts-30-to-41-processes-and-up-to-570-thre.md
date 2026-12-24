---
id: 94a12526cbde
kind: bug
title: Today starts 30 to 41 processes and up to 570 threads per page load; fails where the task limit is small
seq: 1798146001
status: todo
priority: p2
labels:
    - today
    - linux
created: 2026-12-24T22:37:13.820978Z
---

Measured in Sprint 973 with rc.60 on a 32-CPU Linux machine, in a container whose init scope allows 307 tasks: warm loads of the Today page create up to 574 threads; 1248 task creations were denied over 3 loads and the page answered 502 now and then. With the limit at 1024: 3 of 3 loads 200, processes/threads 41/574, 39/543, 30/405. macOS, 18 CPUs: about 23 extra processes, 2 s. Not known to be new; not compared with rc.59. Wanted: at most a few reads at once (for example 6), GOMAXPROCS kept small for the short helper commands, reuse of a read done seconds ago; and when a read cannot start, the page still opens and names the missing part. Test: page loads 10 of 10 with a task limit of 256.
