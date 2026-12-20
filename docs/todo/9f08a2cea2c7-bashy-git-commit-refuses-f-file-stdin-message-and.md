---
id: 9f08a2cea2c7
kind: task
title: 'bashy git commit refuses -F (file/stdin message) and a multi-path pathspec: ''git commit -q -F - -- a b c'' (seen 12-12; -F sighted 14 times on this host)'
seq: 4218
status: done
priority: p0
labels:
    - git
created: 2026-12-13T03:23:50.419217Z
closed: 2026-12-14T04:49:13.466338Z
---

2026-12-20: closed on 12-14 with only the -F half fixed (ea43f980). The multi-path half was refiled as 76e40db3 and fixed in yoke 59d61144 + bashy 031bc598.
