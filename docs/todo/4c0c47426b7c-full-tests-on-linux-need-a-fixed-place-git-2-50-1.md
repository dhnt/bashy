---
id: 4c0c47426b7c
kind: task
title: 'Full tests on Linux need a fixed place: Git 2.50.1, a home under /home, a neutral user name'
seq: 1798146292
status: todo
priority: p2
created: 2026-12-30T00:29:08.027861Z
---

The full tests before rc.64 were red in five places on Linux although the product was right (all proved 2026-12-29 by a second run in a corrected place):

- `yoke/git` compares with `/usr/bin/git`; its expectations are those of Git 2.50. With 2.43 eight tests are red, with 2.56.1 four others (a message, spaces in `worktree list`, the pathspec text of stash).
- `yoke/pkg/indexer` and `pkg/search`: a home under `/var/tmp` is left out by the index.
- `yoke/pkg/skills`: a test user whose name is a word in the skill text.
- `BASHY_ADAPTERS_ROOT` set for the run: `dag` then runs as a separate program.
- three tests of `ycode/pkg/ycodecli`: with a new `bashy` in the search path a helper goes on building in the temporary home while the test removes it.

Wanted: `script/gate-lane.sh` sets up and checks this place (Git version, home, user name, no developer setting), and the ycode tests keep a foreign `bashy` out of their search path. Later: follow Git 2.56 in the four places.
