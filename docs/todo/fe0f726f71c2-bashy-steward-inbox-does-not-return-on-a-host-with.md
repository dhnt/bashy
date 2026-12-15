---
id: fe0f726f71c2
kind: bug
title: bashy steward inbox does not return on a host with a vacant seat (killed after 15s; 1 unread)
seq: 4487
status: todo
priority: p1
labels:
    - steward
reporter: claude-fable5.2
created: 2026-12-15T16:37:26.870354Z
---

Seen 2026-12-15 on the dev box, installed build a82f945, seat VACANT, stdin closed. steward status and steward duties return at once; steward inbox prints nothing and never exits. Root cause not investigated.
