---
id: 5a111d8ce21f
kind: bug
title: 'bashy git worktree add drops submodules: the new worktree stages their removal'
seq: 5171
status: todo
priority: p1
labels:
    - git
created: 2026-12-24T07:15:23.668224Z
---

Confirmed 2026-12-23. In a repository with a submodule, 'bashy git worktree add ../wt' makes a worktree whose index has no entry for it, so 'git status' there shows 'D  sub' and the next commit removes the submodule. Cause: git/worktree.go fills the index from the files only and skips submodule entries. Fix: add the entry and make the empty folder, as host git does. Wait for the 676ed25e commits, which change the same loop.
