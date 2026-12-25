---
id: b2c197f36336
kind: bug
title: 'bashy git: worktree add -b BRANCH PATH START is refused by the native engine'
seq: 4697
status: todo
priority: p2
labels:
    - git
created: 2026-12-16T18:20:08.24044Z
---

Agent wrote 'git -C yoke worktree add -q -b s914-w1 /private/tmp/s914-yoke origin/main' (and without -q) while conducting Sprint 914; documented upstream git flags. Native engine answered 'git worktree is not served by bashy native git engine ... retry with --external=true'. Expected: create branch s914-w1 at origin/main and check it out in the new worktree, as git-worktree(1) documents for -b. Worked around with --external=true; the applet fix is still owed, with a test per flag (-b, -q).
