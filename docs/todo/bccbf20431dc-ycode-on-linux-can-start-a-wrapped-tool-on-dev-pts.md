---
id: bccbf20431dc
kind: bug
title: 'ycode on Linux can start a wrapped tool on /dev/pts/0: move creack/pty v2 to v1 at commit 9246436'
seq: 1798146044
status: done
priority: p1
labels:
    - linux
created: 2026-12-25T09:25:30.927749Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T09:42:39.003918Z
closed_by: claude-opus5.6
---

Same cause as 4beb26f0613b: creack/pty v2 reads the terminal number through a stale pointer when the stack moves, and v2 has no fix. Product use: internal/runtime/wrap/tty.go. Done when: the five Unix imports use github.com/creack/pty at v1.1.25-0.20260601142114-9246436fffe8, go.mod and go.sum carry it, the pty tests are green on Mac and Linux.
