---
id: c5056207e6ce
kind: bug
title: 'interp: TestProcSubstReadOnceInALoop fails or hangs now and then'
seq: 5207
status: done
priority: p2
labels:
    - sh
    - test
created: 2026-12-24T11:47:43.008561Z
closed: 2026-12-24T17:12:07.362111Z
---

Fails on the unchanged engine main (02725b6) too: some runs red, one run hung for 10 minutes. Not from story 0d38953dfe57. Find the root cause (opening the named pipe against its reader is the first suspect) before changing the test.
