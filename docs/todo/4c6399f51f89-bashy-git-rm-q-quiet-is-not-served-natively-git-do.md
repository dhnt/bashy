---
id: 4c6399f51f89
kind: bug
title: bashy git rm -q (--quiet) is not served natively; git documents it
seq: 4209
status: done
priority: p1
labels:
    - git
    - applet-flag
reporter: claude-opus5.5-s838
created: 2026-12-12T22:41:37.665569Z
assignee: agy-opus5.5
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T22:55:41.01618Z
closed_by: claude-opus5.5-s838
---

Found 2026-12-12 while probing clone behaviour: 'git rm -q --cached PATH' and 'git rm -q PATH' return 'not supported by the pure-Go implementation' (falls to host git); 'git rm --cached PATH' and 'git rm PATH' are native. -q/--quiet is documented in git-rm(1) ('git rm normally outputs one line for each file removed; this option suppresses that output'). Agents and scripts pass -q routinely. Fix in yoke git rm (accept -q/--quiet, and check the other documented git-rm flags: -r, -f, -n/--dry-run, --ignore-unmatch, --pathspec-from-file); tests against real git output.
