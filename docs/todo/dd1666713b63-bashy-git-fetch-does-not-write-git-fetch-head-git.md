---
id: dd1666713b63
kind: bug
title: bashy git fetch does not write .git/FETCH_HEAD; git rev-parse FETCH_HEAD fails after a native fetch
seq: 4205
status: done
priority: p0
labels:
    - git
    - applet-flag
reporter: claude-opus5.5-s838
created: 2026-12-12T21:17:29.830574Z
assignee: claude-opus5.5
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T22:09:32.166896Z
closed_by: claude-opus5.5-s838
---

Root-caused by run 168 (2026-12-12): under bashy (agent-shell shims), 'git fetch' is served by the pure-Go engine and answers 'Already up to date.' without writing .git/FETCH_HEAD, so 'git rev-parse FETCH_HEAD' fails ('ambiguous argument FETCH_HEAD'). git-fetch(1) documents FETCH_HEAD: the fetched refs are written to .git/FETCH_HEAD (one line per ref, 'SHA<TAB>[not-for-merge]<TAB>branch|tag ... of URL'), and git rev-parse/merge/log FETCH_HEAD read it. Agents use 'git fetch origin X && git rev-parse FETCH_HEAD' routinely; scripts/verify-local-release-gate.sh does. Fix in yoke git fetch (typed + Exec): write FETCH_HEAD in git's format for every fetch (also when nothing new arrived), and resolve FETCH_HEAD in rev-parse/log/merge/show. Tests against real git's FETCH_HEAD content for a branch fetch, a refspec fetch and a no-op fetch.
