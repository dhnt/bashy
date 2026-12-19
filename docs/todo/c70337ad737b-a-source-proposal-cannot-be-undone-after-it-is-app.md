---
id: c70337ad737b
kind: bug
title: A source proposal cannot be undone after it is approved
seq: 4865
status: todo
priority: p1
labels:
    - shaping
reporter: qiangli
created: 2026-12-19T00:41:19.378671Z
parent: af103279daf5
---

Found 2026-12-18 on the shaping-lane run of S930.2. For a managed source checkout 'bashy shape undo src/REPO' only closes an open proposal; once a proposal is approved and merged into the local branch there is no undo. 'bashy src revert REPO' resets the whole local branch to pristine, which drops every approved proposal, not the last one. A shaped app has undo and restore through the trusted gate; a source proposal should have the same, as a new forward commit.
