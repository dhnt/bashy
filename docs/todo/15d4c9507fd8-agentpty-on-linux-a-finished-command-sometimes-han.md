---
id: 15d4c9507fd8
kind: bug
title: 'agentpty on Linux: a finished command sometimes hangs for ever, and the attempted fix loses its output'
seq: 5147
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T02:44:33.938082Z
---

agentpty.Run has two failures on Linux. Measured 2026-12-23, each on a quiet 32 core machine:

- yoke 1edeec3f (main): Run never loses output, but sometimes never returns after the child has exited. It ignores SIGTERM while it hangs. Script: `echo FIRST; (sleep 2) & echo LAST; exit 0`, four processes at once, three of four hung.
- yoke 63fa7d7b and e6bf6064 (Sprint 967, taken out before main): Run always returns, but loses ALL output in some runs, also for a plain `echo FIRST; echo LAST; exit 0` (2 of 20) and in 131 of 240 runs of TestRunReturnsPromptlyWhenGrandchildHoldsTTY. It happens exactly when the 250 ms quiet limit ends the read.

Both look like one cause: the reader of the PTY master sometimes receives nothing although the child has written. Find that first (blocking mode and the runtime poller after Setsize, who else reads the master, hang-up of the session leader). Do not tune the time limit.

Done when the cause is recorded and 500 runs of the plain, the grandchild and the ignore-HUP script on Linux, eight at a time, return within 3 s with every byte. Related: 4beb26f0.
