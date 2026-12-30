---
id: a83f3f1cbd57
kind: bug
title: 'bashy ran: under load a run receipt is dropped without a word when its lock is busy for 65 ms'
seq: 1798146306
status: todo
priority: p2
labels:
    - macos
    - test
created: 2026-12-30T05:34:28.030459Z
sprint: 1006
sprint_id: 73990730-1310-5fd6-940e-73cb6b149ed5
sprint_title: Install the pages as an app from the browser (iPhone and Android)
---

Found 2026-12-29 (Javier, rehearsal of rc.65-dev, macOS): TestScriptRan failed once because the receipt of one of 8 parallel runs was missing. lockRan gives up after 65 ms and drops the receipt silently. Likely cause, not proven. Rule: nothing dropped in silence. Do: prove it with a held lock; then keep the receipt (one file for each run, or append without the lock) or say that it was dropped, without slowing the shell. No longer limit only to make the test green. For rc.66-dev.
