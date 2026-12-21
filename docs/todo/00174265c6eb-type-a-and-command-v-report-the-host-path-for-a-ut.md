---
id: 00174265c6eb
kind: bug
title: type -a and command -v report the host path for a utility that bashy runs as its applet
seq: 4985
status: todo
priority: p1
labels:
    - bashy
created: 2026-12-21T14:55:19.903134Z
---

Split from 09d25223 (Sprint 385). Inside a bashy script with PATH=/usr/bin:/bin, `type -a find` says "find is /usr/bin/find" and `command -v find` prints /usr/bin/find, but `find` runs the qiangli/coreutils applet (find --version says so). Same for sed, awk, grep, sort, tar, stat and most coreutils names. A script cannot tell which implementation it gets. Expected: type/command -v describe what will run (or the applet runs only when it is what PATH resolves).
