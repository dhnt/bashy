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
reporter: claude-fc54dc6e
created: 2026-12-23T23:51:23.82875Z
---

The native git engine refuses `git commit --amend --no-edit`, a documented git flag (keep the previous message). Expected: amend HEAD with the staged changes and keep its message. Workaround used: git commit --amend -F FILE. Add a test against the documented behaviour.
