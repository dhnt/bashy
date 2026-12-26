---
id: 8a49e8d45e8e
kind: bug
title: The gateway refuses every workspace when the account's home folder does not exist, and the error blames the workspace (TestWorkspaceGrants on Linux as nobody)
seq: 1798146093
status: todo
priority: p1
created: 2026-12-26T14:43:30.654075Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

Root cause: internal/gatewaypolicy/groups.go Workspace() resolves the account home and HOME with EvalSymlinks and returns the 'outside an allowed workspace' refusal when either does not exist. Reproduced on macOS with HOME=/nonexistent; with a real HOME or HOME empty the test passes. Older than S990.1: red with the same error at dccec17e0 and its parent 0c96f43344b9 on Linux as nobody. Fix: a home that does not exist (ErrNotExist only) has nothing to protect, so skip it; any other error still refuses, and the error names the home folder and what to correct. The grant check itself does not change. Tests: HOME missing with an allowed workspace passes, HOME missing with a folder outside is refused, an unreadable home is refused with the new error.
