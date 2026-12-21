---
id: 0c9a6a50938c
kind: bug
title: p0 native bashy git refuses 'git show -s --format=%cI <merge commit>' ('not served by the native git engine') and needs host git for 'git log -1 --format=...'. Legit flags/forms agents and release tooling use; broke rc.55 release-dist (image bashy rc.52) on a merge-commit candidate (bashy 56388803). Release tool now reads commit time via go-git (bashy 64674e1c); the engine still needs the fix with a test per form against real git.
seq: 4305
status: done
priority: p0
created: 2026-12-13T16:58:49.221443Z
closed: 2026-12-21T10:17:20.772901Z
---

## Consolidated, 2026-12-21

The same work as todo 3bbc62b7 (Sprint 949): the bashy git parity gaps are one story there, and this case is acceptance line 5. Evidence from here is copied to it. Work continues there.
