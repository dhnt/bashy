---
id: 09d252231fa4
kind: bug
title: find applet refuses -quit (GNU and BSD find support it); inside bashy scripts it also shadows /usr/bin/find while type reports /usr/bin/find
seq: 4981
status: todo
priority: p2
labels:
    - coreutils
created: 2026-12-21T14:49:30.07365Z
---

Found 2026-12-21 by claude-2de4b155 (Sprint 385) running the POSIX harness kit's launcher under bashy (dry verb).

What the agent wrote: `find DIR -type f -name journal -size 0c -print -quit | grep -q .` (harness kit retrieve-campaign-evidence.sh, install-harness-transfer.sh, run-gnu-reference.sh; 10 call sites).
Expected: GNU find and BSD find both accept -quit (stop after the first match); /usr/bin/find on macOS prints the match, exit 0.
Got under bashy: `find: unknown predicate '-quit'`, exit 2. In `! find ... -print -quit | grep -q .` the error leaves the pipe empty, so a safety check (empty journal, symbolic link in the evidence tree, nested public files) silently PASSES.

Repro (this dev box): env -i HOME=$HOME PATH=/usr/bin:/bin "$(command -v bashy)" -c 'type -a find; find /tmp -maxdepth 0 -print -quit; echo rc=$?'
  -> "find is /usr/bin/find", then the applet's error, rc=2. `/usr/bin/find /tmp -maxdepth 0 -print -quit` -> /tmp, rc=0.

Two defects: (1) the find applet lacks -quit (owner rule: legitimate upstream flag refused = p0; fix with a test against documented GNU behaviour); (2) `type -a find` reports /usr/bin/find while the applet runs, so a script cannot see which find it gets.
Release freeze rc.59 is on: fix on a review branch; landing after the freeze or with the release manager's OK.

## Root cause and fix (2026-12-21, claude-2de4b155)
Root cause: product gap. `-quit` is not in POSIX but GNU and BSD find both document it; the applet's parser never had it and returned "unknown predicate". Exposed when the POSIX harness kit's launcher began running its scripts under bashy (kit todo a40ea172).
Fix: coreutils `review/09d25223` 8c855630 (cmds/find: quitExpr; and/or stop evaluating after -quit; the walker visits nothing more; pending -exec + still run; exit status unchanged), tests in cmds/find/quit_test.go (10 fail without the fix). The `type -a find` misreport is split out to its own todo.
