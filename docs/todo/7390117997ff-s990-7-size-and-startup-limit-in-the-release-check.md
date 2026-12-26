---
id: 7390117997ff
kind: test
title: S990.7 Size and startup limit in the release check
seq: 1798146082
status: todo
priority: p2
created: 2026-12-26T04:12:54.461606Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

Fails a release when the program grows past the limit or starts slower. Today: 264 MB, 60 to 90 ms, 137 MB memory on macOS. Set the limit after S990.1. Also find the roughly 20 ms that depends on the bashy home folder.

Plan: docs/plan-empty-shell-and-optional.md

**Finding (2026-12-26).** Same method, macOS: an empty program 12 ms, bashy 67 ms, 60 ms after the S990.1 cuts, 47 ms with an empty home folder. So about 13 ms is the home folder and 16 ms library setup. State the limit as time above an empty program on the same machine, median of 15 runs.
