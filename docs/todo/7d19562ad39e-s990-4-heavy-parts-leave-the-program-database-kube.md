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

## Merged, 2026-12-26

On public main after rc.63: yoke cd49d0a5, ycode 04854bf6, outpost 5bbe4bb2, bashy c592cf69. The full agentos suite, command and release-tool tests pass on the Linux gate host; all six release targets are within their new size limits (about 17 MB smaller each). Goes out with the next release.
