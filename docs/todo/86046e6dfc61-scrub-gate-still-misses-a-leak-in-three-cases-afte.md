---
id: 86046e6dfc61
kind: security
title: scrub gate still misses a leak in three cases after the fail-closed fix
seq: 5121
status: todo
priority: p1
created: 2026-12-23T19:41:06.127981Z
---

Found 2026-12-23 while checking f02354d3 (49389c3d55ff) with host git and /bin/bash. Each exits 0 and must exit 1:
1. A staged file with a non-ASCII name: git prints the name quoted, the gate does not find that path and skips it. Use NUL-separated names (-z).
2. An address staged and then removed from the working copy: the gate reads the working copy, not what will be committed. Read the staged content.
3. A malformed line in .scrub-patterns.local: grep fails, its error is hidden and counts as no match. The gate must refuse and name the bad pattern.
Keep: planted address refused, clean set passes, failing git refused, bash 3.2 works. Add a regression test for every case.
