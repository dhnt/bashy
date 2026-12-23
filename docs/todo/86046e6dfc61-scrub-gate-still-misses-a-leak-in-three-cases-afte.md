---
id: 86046e6dfc61
kind: security
title: scrub gate still misses a leak in three cases after the fail-closed fix
seq: 5121
status: done
priority: p1
created: 2026-12-23T19:41:06.127981Z
closed: 2026-12-23T19:45:28.442638Z
---

Found 2026-12-23 while checking f02354d3 (49389c3d55ff) with host git and /bin/bash. Each exits 0 and must exit 1:
1. A staged file with a non-ASCII name: git prints the name quoted, the gate does not find that path and skips it. Use NUL-separated names (-z).
2. An address staged and then removed from the working copy: the gate reads the working copy, not what will be committed. Read the staged content.
3. A malformed line in .scrub-patterns.local: grep fails, its error is hidden and counts as no match. The gate must refuse and name the bad pattern.
Keep: planted address refused, clean set passes, failing git refused, bash 3.2 works. Add a regression test for every case.

## Root cause (2026-12-23)

All three are product defects in `script/scrub-gate.sh`:
1. Git quotes non-ASCII paths by default unless `-z` is passed, so `[ -f "$f" ]` missed the path and skipped scanning. Fixed by reading NUL-separated output from `git ls-files -z` and `git diff --cached --name-only -z --diff-filter=ACMR` via a temp file (bash 3.2 safe).
2. `grep` scanned the working-copy path `$f` instead of the staged index blob, so an address staged and then removed from the working copy passed. Fixed by materializing each staged file with `git show ":$f"` (skipping `160000` gitlinks via `git ls-files --stage -z`).
3. `if hits=$(grep -nE -- "$p" ... 2>/dev/null); then` hid stderr and treated `grep` exit code `>=2` (malformed ERE) the same as exit code `1` (no match). Fixed by capturing `rc` and stderr and exiting `1` with the offending pattern name when `rc >= 2`.
