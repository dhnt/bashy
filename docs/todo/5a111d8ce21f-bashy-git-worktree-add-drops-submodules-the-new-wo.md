---
id: 5a111d8ce21f
kind: bug
title: 'bashy git worktree add drops submodules: the new worktree stages their removal'
seq: 5171
status: done
priority: p0
labels:
    - git
created: 2026-12-24T07:15:23.668224Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:49.231523Z
closed_by: claude-opus5.6
---

Confirmed 2026-12-23. In a repository with a submodule, 'bashy git worktree add ../wt' makes a worktree whose index has no entry for it, so 'git status' there shows 'D  sub' and the next commit removes the submodule. Cause: git/worktree.go fills the index from the files only and skips submodule entries. Fix: add the entry and make the empty folder, as host git does. Wait for the 676ed25e commits, which change the same loop.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Root cause: worktree add left the submodule entries out of the new index.

Code: yoke branch `s982-final` (8675b2f9), not on main. Reviewed. The whole git package passes on a Mac.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
