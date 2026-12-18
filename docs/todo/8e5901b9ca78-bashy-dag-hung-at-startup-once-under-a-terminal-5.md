---
id: 8e5901b9ca78
kind: bug
title: 'bashy dag hung at startup once under a terminal: 5 target logs open and empty, no child, futex wait, 19+ min'
seq: 4787
status: todo
priority: p3
labels:
    - dag
created: 2026-12-18T00:03:07.319099Z
---

Seen 2026-12-17 on the Linux gate host while recording examples/on-call-elf/demo.bsh --down under asciinema 2.4.0, twice, both times at check-seat. Cause found on the second time: the bashy dag process had one thread blocked in write(2) to its terminal, while asciinema's main process sat in wait4 with its two helper processes defunct, so nobody drained the pty; the cast stopped at about 41 s (up-steward preflight) both times. Not a bashy defect as far as measured: the same target under script(1) passed 3 of 3 and once without a terminal, and the fresh-clone run without a terminal passed 9 of 9. Why asciinema stopped reading is not known. Kept open at p3 only in case a goroutine dump (GOTRACEBACK=all, kill -ABRT) ever shows a bashy wait instead.
