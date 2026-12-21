---
id: 24cf12e759f6
kind: bug
title: command -v does not report bashy's in-process utilities (timeout), so scripts' guards pick a host program or fail (Windows finds System32\timeout.exe)
seq: 5015
status: todo
priority: p2
labels:
    - shell
created: 2026-12-21T22:27:58.284172Z
---

rc.59 real-agent lane prep: 'bashy timeout 2 echo hi' and bashy -c 'timeout 2 echo hi' work (in-process coreutils, supports --signal/--kill-after), but bashy -c 'command -v timeout' prints nothing on macOS and 'type timeout' says not found; command -v reports host binaries only (ls -> /bin/ls, dirname -> /usr/bin/dirname). On Windows the same guard finds C:\Windows\system32\timeout (a wait command, different semantics). scripts/test-shaping-hello-world.sh guards with 'command -v timeout || command -v gtimeout' and then execs it, so the lane cannot run on macOS without GNU coreutils and would use the wrong program on Windows. Classification: product (shell lookup vs in-process utility set). Fix direction: command -v/type report the in-process utility (with a stable spelling that exec can run), and prefer it over a same-named host program that is not the POSIX one on Windows; or the lane calls bashy timeout explicitly.
