---
id: 766bfbc73b76
kind: bug
title: outpost ssh exec drops piped input and still exits 0
seq: 1798146083
status: todo
priority: p1
created: 2026-12-26T04:12:54.854275Z
---

Seen 2026-12-25 on rc.61, Mac to Mac: 'echo hi | bashy outpost ssh exec HOST -- cat' prints nothing and exits 0. A script piped to 'python3 -' never ran and nothing said so. Expected: input is forwarded like ssh, or a clear error. Root cause not investigated.
