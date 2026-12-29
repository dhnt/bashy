---
id: e510de349967
kind: bug
title: 'Help of the shipped default commands reaches the network in the test: 68 failures on bashy main'
seq: 1798146231
status: todo
priority: p1
labels:
    - test
created: 2026-12-29T03:20:47.072878Z
---

Seen 2026-12-28 on a development Mac at bashy 3a4a1e043: in bundled/defaults, TestEveryDefaultVerbHelpPrintsUsageAndCallsNothing fails, 68 results counting the parent, each with 'help reached the network: CONNECT github.com:443' twice. The other 56 tests of the module pass. Cause not known: first check the venue (a missing local source or tool cache may cause the download) against the last green run, then the code. Matters for the tests of the next release (Sprint 997).
