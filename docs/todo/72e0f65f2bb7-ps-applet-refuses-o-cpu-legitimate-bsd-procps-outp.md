---
id: 72e0f65f2bb7
kind: bug
title: ps applet refuses -o %cpu (legitimate BSD/procps output field)
seq: 4564
status: todo
priority: p2
created: 2026-12-15T20:26:19.084894Z
---

Seen 2026-12-15 by the S895 conductor on macOS: 'ps -o pid=,etime=,%cpu=,command= -p PID' exits 2 with 'unknown output format "%cpu"'. %cpu (and pcpu) are documented output fields in both BSD ps and procps ps. Task: checking whether a stalled worker process was using CPU. Fix the applet and add a test per field against the real tool's documented behaviour.
