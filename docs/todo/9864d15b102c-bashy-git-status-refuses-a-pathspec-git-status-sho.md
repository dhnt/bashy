---
id: 9864d15b102c
kind: task
title: 'bashy git status refuses a pathspec: ''git status --short docs'' (seen 12-12 checking umbrella doc changes); serve it natively with a test against real git'
seq: 4217
status: done
priority: p0
labels:
    - git
created: 2026-12-13T03:23:09.246465Z
assignee: claude-opus5.5
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
closed: 2026-12-21T10:17:27.842205Z
closed_by: claude-opus5.5
---

Agent wrote: git status --short docs. Expected: short status limited to paths under docs, as git-status(1) documents (<pathspec>...). Got: 'not served by the native git engine; retry with --external=true'. Task: verifying files before a pathspec commit in the umbrella. Related live claim: story 850/2c557003917d (other git flag refusals).

## Consolidated, 2026-12-21

The same work as todo 3bbc62b7 (Sprint 949): the bashy git parity gaps are one story there, and this case is acceptance line 2. Evidence from here is copied to it. Work continues there.
