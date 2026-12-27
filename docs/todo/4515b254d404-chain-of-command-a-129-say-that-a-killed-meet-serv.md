---
id: 4515b254d404
kind: task
title: 'Chain-of-command A-129: say that a killed meet server leaves its secret file'
seq: 1798146099
status: done
priority: p3
created: 2026-12-26T20:26:59.711062Z
closed: 2026-12-27T04:15:48.652797Z
---

Wording only, no behaviour change. A-129 says the Steward window's secret file is removed when the server stops. That holds when the server ends by its command. A server ended by SIGTERM leaves the file; it holds a dead secret that the next start replaces. Two prepared commits by zcode: yoke 73053779 (comments in pkg/meet/steward_door.go and its test) and bashy f2bef0104 (the A-129 sentence), kept in the builder's clones. Take them after the next tag; run TestStewardDoorSecretStaysHidden and the chain-of-command judge.

Ready, 2026-12-26: the wording for the contract (bashy) and the comment and test (yoke) is written and applies to the current heads. The two patches are in the private handoff folder, `rc61/a129-patches`. Apply, run `TestStewardDoorSecretStaysHidden` and the chain-of-command judge, then merge.
