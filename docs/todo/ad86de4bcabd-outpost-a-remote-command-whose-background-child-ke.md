---
id: ad86de4bcabd
kind: bug
title: 'outpost: a remote command whose background child keeps the output open returns after 2 s with status 1'
seq: 5241
status: todo
priority: p1
labels:
    - outpost
created: 2026-12-24T20:05:21.989949Z
---

**Defect.** Remote command execution over SSH without a terminal: when a background child keeps the output open (`/bin/sleep 3 & echo parent`), the caller waits 2 s and gets status 1 with `exec: WaitDelay expired before I/O complete`, although the command succeeded. Measured on macOS at e1633e65: 2.09 s, status 1. With the child's output sent to /dev/null: 0.10 s, status 0.

**Cause.** `internal/agent/shell/local.go` `runLocal`: `cmd.WaitDelay = 2 * time.Second`, and `exitCodeFromError` turns `exec.ErrWaitDelay` into status 1. In the code since cbe7c92 (2026-10-07). Before that, 45c15c0 closed the output as soon as the command returned.

**The test hides it.** `TestSSHHandlerExecDetachedOutputDoesNotHoldChannel` is green only because its helper never runs: the test starts it by a quoted name, and the shell loses such a background command at exit (todo 775b75d158cc). When the helper did start in time, the test was red after 2 s, once, in the whole run of 2026-12-24. Fixing the shell defect alone will make this test red every time.

**Done when** the command above returns promptly with the command's own status, foreground output is still delivered complete, and the test first proves that its helper has started.

**Ways to fix (no code yet).**

1. Treat `exec.ErrWaitDelay` after a successful exit as the command's own status. Smallest; the 2 s delay stays.
2. Also shorten the delay. Risk: slow foreground output can be cut off.
3. Own the output pipes: when the command has exited, drain what is already there and close, as the code did before cbe7c92. Prompt and complete. Risk: late output of the child is dropped, and a child that writes later gets a broken pipe.

Suggestion: 3 with the status rule of 1.
