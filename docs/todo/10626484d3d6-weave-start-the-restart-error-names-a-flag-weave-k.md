---
id: 10626484d3d6
kind: bug
title: 'weave start: the restart error names a flag weave kill does not have (--issue)'
seq: 4348
status: todo
priority: p2
created: 2026-12-13T20:24:38.778533Z
---

2026-12-13, Sprint 856. weave start --resume --run 47 refused with: prior child termination is unverified; run bashy weave kill --issue 47 ... or bashy weave reconcile 47. weave kill rejects --issue (unknown flag); the working forms are weave kill 47 and weave reconcile 47. An error must name a fix that runs as written: correct the message and add a test that the named command parses.
