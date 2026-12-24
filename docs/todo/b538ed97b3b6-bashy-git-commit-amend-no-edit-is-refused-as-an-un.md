---
id: b538ed97b3b6
kind: bug
title: bashy git commit --amend --no-edit is refused as an unknown flag
seq: 5137
status: todo
priority: p0
labels:
    - yoke
    - git
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
reporter: claude-fc54dc6e
created: 2026-12-23T23:51:23.82875Z
---

The native git engine refuses `git commit --amend --no-edit`, a documented git flag (keep the previous message). Expected: amend HEAD with the staged changes and keep its message. Workaround used: git commit --amend -F FILE. Add a test against the documented behaviour.

Evidence, 2026-12-23: fixed in bashy 7a55955a (branch sprint-967-git), checked against host git and accepted by the supervisor. Submitted; done only once merged.

Accepted by claude-44adbcd5, waiting for merge: bashy 7a55955a (branch sprint-967-git).
