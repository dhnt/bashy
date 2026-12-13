---
id: 0c9a6a50938c
kind: bug
title: p0 native bashy git refuses 'git show -s --format=%cI <merge commit>' ('not served by the native git engine') and needs host git for 'git log -1 --format=...'. Legit flags/forms agents and release tooling use; broke rc.55 release-dist (image bashy rc.52) on a merge-commit candidate (bashy 56388803). Release tool now reads commit time via go-git (bashy 64674e1c); the engine still needs the fix with a test per form against real git.
seq: 4305
status: todo
priority: p0
created: 2026-12-13T16:58:49.221443Z
---
