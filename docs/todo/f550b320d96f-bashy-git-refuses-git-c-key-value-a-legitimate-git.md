---
id: f550b320d96f
kind: task
title: bashy git refuses 'git -c KEY=VALUE ...', a legitimate git flag that Go's own build runs
seq: 4663
status: todo
priority: p2
created: 2026-12-16T08:05:03.594501Z
---

Applet refuses a legitimate git flag (owner rule: top-priority product defect).

1. 'git -c KEY=VALUE ...': Go's own VCS stamping runs 'git -c log.showsignature=false log --no-decorate -n1 --format=format:%H:%ct HEAD'. In the official build image (no host git) bashy's pure-Go git answers 'git: "-c" needs host Git but no git binary is on PATH', exit 1. Expected (git(1)): -c sets a configuration parameter for this one invocation; at minimum -c log.showsignature=false must be honoured or safely ignored for log/status.
2. 'git show REV:PATH' (for example 'git show vX.Y.Z:some/file.go') answers 'is not served by the native git engine; retry with --external=true', with no host-git fallback by default. Release skill-scripts that read a file at a tag therefore fail under bashy --bashsharp (seen in Sprint 899; the step was run by hand with host git).
3. 'git status --porcelain=v2' is also refused by the native engine.

Fix in the git applet with a test per form against real git behaviour. Note: building outpost through '$BASHY go' did NOT fix the dist's outpost VCS-stamp failure (Sprint 899, attempt 8), so item 1 may not be that failure's root cause; that failure is tracked as p1 5e046548.
