---
id: 1fc041dbff70
kind: bug
title: 'Windows: outpost SSH (port 2222) is late after an outpost restart; one 51 s measurement, two unexplained 7-10 min gaps'
seq: 5006
status: todo
priority: p2
labels:
    - windows
    - outpost
reporter: claude-2de4b155
created: 2026-12-21T21:22:28.970088Z
---

Seen 2026-12-21 while testing 245c91c0 on the Windows QA host (rc.57), over the outpost SSH route.
Measured (L4, installer killed half way): the outpost process was back at 12:30:55 local; port 2222 listened again at 12:31:46, 51 s later (host-side watchdog, Get-NetTCPConnection every second). From the client, SSH failed with 'Connection refused' and then worked 115 s after the session dropped.
Not measured: in L1 (an upgrade, outpost down 10.4 s) and L2 (tree killed, back in 44.4 s), SSH first worked about 7 and 10 minutes after outpost was back. For those runs there is no host-side port record. The client loop ran under bashy and printed bashy loop-advice lines (command timeout, exit 255, retryable false), so a client-side cause is not ruled out.
Expected: outpost's SSH listens within a few seconds of the daemon start, and an agent reconnecting is not held off by the client either.
Next step: repeat one restart with the host-side port log and a plain /usr/bin/ssh client loop. Then classify: listener start in outpost, or client (bashy loop guard, name resolution).
