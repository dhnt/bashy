---
id: 2b24d825fef3
kind: bug
title: 'Linux, under an agent marker: bashy -c ''exec PROGRAM'' does not hand the socketpair to PROGRAM (TestExecExternalStreamsOverSocketpair/agent red since it was added)'
seq: 4982
status: done
priority: p1
labels:
    - linux
created: 2026-12-21T16:21:36.402416Z
closed: 2026-12-24T15:59:51.554155Z
---

Found by the rc.59 gate (Sprint 950) on the gate host Linux lane, bashy 48a218fa. cmd/bashy TestExecExternalStreamsOverSocketpair/agent (CLAUDECODE=1 BASHY_AGENT=elf) fails with 'no reply before end of input: bashy -c exec PROGRAM did not hand the socket to PROGRAM': 3 of 3 runs alone, so not load. /plain passes. On macOS both modes pass (dev box, frozen commit). Root of the timeline: it fails on Linux at 30fa0997 (2026-12-17), the commit that added the test (2 of 2 runs), so it was never green on Linux. Not a regression from rc.58 or rc.59. Classification: PRODUCT gap on Linux in the agent dispatch path of 'exec' (the ssh ProxyCommand case from Sprint 921 story 461349a3a597); the code cause is not identified yet. Next: trace how the agent-marker dispatch of 'exec' differs on Linux (fd inheritance or a wrapper process between bashy and PROGRAM).
