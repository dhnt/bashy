---
id: 6d5a06c52697
kind: test
title: 'coreutils tests on Linux can open /dev/pts/0 through creack/pty v2: use v1 at commit 9246436'
seq: 1798146045
status: todo
priority: p2
labels:
    - linux
created: 2026-12-25T09:25:31.254559Z
---

Same cause as 4beb26f0613b. Tests only (stty, tty, who, nohup, pax, mesg, lp, ps, talk, test, schedule); no product code uses it. A test may then act on another session's terminal or fail now and then. Done when: imports and go.mod use github.com/creack/pty at v1.1.25-0.20260601142114-9246436fffe8 and the packages are green on Linux.
