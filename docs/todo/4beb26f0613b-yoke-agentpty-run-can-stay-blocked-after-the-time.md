---
id: 4beb26f0613b
kind: bug
title: 'yoke agentpty: Run can stay blocked after the time-limit kill, and two tests fail now and then'
seq: 5137
status: done
priority: p1
labels:
    - yoke
created: 2026-12-23T23:43:17.005687Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T09:25:38.928677Z
closed_by: claude-opus5.6
---

Not caused by the hold change 1f4326b3: base ac800ad8 shows the same. Linux gate lane. (1) TestRunDoesNotAnswerTrustTextAfterFirstInput hangs: whole package 30 repeats each, 10 in parallel: base 3 hangs, new 2. Alone, 60 processes in parallel at base: 30 of 60 hung, 122 single passes. In a hang the fake tool has not finished after 20 s, the max-runtime watchdog kills it, and then Run stays in io.Copy on the PTY master (pty.go:517) and never reaches cmd.Wait: the tool is a zombie and a live check found no process holding its pts. So a worker stopped by a time limit can leave its wrapper waiting for ever. Not known yet: why the tool did not get both lines in 20 s, and why the master read gets no end. (2) TestPTYKeyboardTwoClientsCompete: base 28 of 600 fail, new 34 of 600: control_keyboard_test.go:216, bob is refused as alice still holds control right after alice.Release() returned, so Release probably returns before the server has freed it. (3) Seen on base only: TestPTYSteerHeldWhilePersonTypes 2 of 30, TestPTYKeyboardSteerHeldDuringControl 1 of 30, cause not looked at. No skip or longer timeout before the causes are recorded.

2026-12-24, rc.60 comparison run on Linux: TestRunDoesNotAnswerTrustTextAfterFirstInput failed another way, at once: 'pty.Open: open /dev/pts/0: permission denied', exit 127. Cause not known; it may come from that run's own setup (an ordinary user in a private mount namespace). Check this first: if the setup is the cause, fix the runner, not the product.
