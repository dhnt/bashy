---
id: 7d19562ad39e
kind: refactor
title: 'S990.4 Heavy parts leave the program: database, Kubernetes, file browser, browser control, ycode'
seq: 1798146079
status: done
priority: p2
created: 2026-12-26T04:12:53.179363Z
closed: 2026-12-27T07:57:47.170108Z
---

Back on Sprint 990 the same day: the owner asked its session to keep working on it. Work on branches; nothing into a main before the tag without the supervisor's yes.

## Partly merged, 2026-12-26

On public main after rc.63 (bashy c592cf69, yoke cd49d0a5): only the 22 grammars bashy uses are embedded, and the file browser's page files are fetched once, on first use, by a pinned address and checksum. That makes the program about 17 MB smaller on each platform.

## Closed with the numbers, 2026-12-26

Measured on public main (bashy c592cf69). The line that said Kubernetes was still inside was wrong: S990.1 had already removed it.

| Part | Size in the program | Decision |
|---|---|---|
| Kubernetes | 0 | already out |
| browser control | about 0.5 MB | stays: a download would cost more than it saves |
| ycode | about 1.0 MB | stays, same reason |
| database | about 5.2 MB | stays: the core commands use it |

A much smaller program needs the two-program design in docs/plan-empty-shell-and-optional.md. That is new work and needs the owner's yes.
