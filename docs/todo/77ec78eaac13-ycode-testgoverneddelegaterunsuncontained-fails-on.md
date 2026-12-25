---
id: 77ec78eaac13
kind: test
title: 'ycode TestGovernedDelegateRunsUncontained fails on a Mac: bashy''s background update check writes into the test''s home'
seq: 1798146046
status: done
priority: p1
created: 2026-12-25T09:49:51.476105Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T09:53:24.959373Z
closed_by: claude-opus5.6
---

Cause: a fresh BASHY_HOME starts the daily update check in the background; it outlives the command and writes update/state.json while the test removes the directory. The command under test starts the check itself, and the executor passes only the variables its YAML names, so an environment switch in the test does not reach it. Linux was green because that run used a development build, which skips the check. Fix: the test stores `self update --mode off` in its home. Red 3 of 3 before.
