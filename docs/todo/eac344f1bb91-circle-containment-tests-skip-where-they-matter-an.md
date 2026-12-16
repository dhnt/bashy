---
id: eac344f1bb91
kind: bug
title: Circle containment tests skip where they matter and miss refusals
seq: 4599
status: todo
priority: p1
labels:
    - remote-worker
    - security
reporter: claude-fable5.2
created: 2026-12-16T02:18:26.992292Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
---

TestCircleWorkerContainment, TestCircleNonCodexWorkerContainmentAndBroker and TestCircleStopGroupPreservesStagingCleanup skip when the bashy on PATH lacks the Linux launcher; on the gate host they must fail, not skip. Missing assertions: absolute URL, CONNECT, GET on a POST route, a non-zero to non-zero ref update, push options, a home-directory read and a non-broker address from inside a worker, a setsid child surviving stop. Found by the independent security read of Sprint 897 (yoke a0bc7f20..eadd5988), 2026-12-16.
