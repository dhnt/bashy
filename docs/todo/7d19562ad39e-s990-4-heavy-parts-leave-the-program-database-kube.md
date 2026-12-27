---
id: 7d19562ad39e
kind: refactor
title: 'S990.4 Heavy parts leave the program: database, Kubernetes, file browser, browser control, ycode'
seq: 1798146079
status: done
priority: p2
created: 2026-12-26T04:12:53.179363Z
closed: 2026-12-27T04:56:47.225932Z
---

Back on Sprint 990 the same day: the owner asked its session to keep working on it. Work on branches; nothing into a main before the tag without the supervisor's yes.

## Partly merged, 2026-12-26

On public main after rc.63 (bashy c592cf69, yoke cd49d0a5): only the 22 grammars bashy uses are embedded, and the file browser's page files are fetched once, on first use, by a pinned address and checksum. That makes the program about 17 MB smaller on each platform.

Left: the database, Kubernetes, browser control and ycode are still inside the program.
