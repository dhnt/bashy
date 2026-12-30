---
id: 18061673d0f6
kind: task
title: 'Usage counter: a write can get lost without an error when the lock is held longer than five seconds'
seq: 1798146372
status: todo
created: 2026-12-30T21:14:48.678336Z
---

Found by Gita in the gates of rc.67-dev: TestMultiprocessLegacyRecordDoesNotLoseCounters recorded 79 of 80 once on a stalled computer; 10 of 10 pass on rc.66 and rc.67. With a lock held 5.6 seconds one write is dropped and the program still ends with 0. Not new in rc.67. Wanted: wait longer or keep the write for the next time, and never lose it in silence; contract line and a test with a held lock.
