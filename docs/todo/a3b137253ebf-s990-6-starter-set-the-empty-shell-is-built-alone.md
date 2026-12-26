---
id: a3b137253ebf
kind: feature
title: 'S990.6 Included set: the empty shell is built alone, 19 tool families are installed beside it'
seq: 1798146081
status: todo
priority: p2
created: 2026-12-26T04:12:54.05959Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

After S990.3 and S990.4. The set is steps 1 to 16 of the ladder plus go, gh and rg, at most 20 families; mostly yoke feature commands. go is downloaded on the first build. python is on demand. Done when: a default install behaves as today, an empty install has only step 0, and each set member can be removed and added.

Plan: docs/plan-empty-shell-and-optional.md

From S990.2 (2026-12-26): when the small tools leave the program, ship them as one file chosen by name. 56 of them took 6.3 MB; since then `tar`, `tree`, `stat`, `atq` and `atrm` are small too. `watch` and `why` still link large libraries.
