---
id: 7f9754f5d62b
kind: test
title: 'bash53suite: two tests fail when the run shares its terminal with another process group'
seq: 1798146034
status: done
priority: p2
labels:
    - bashy
    - test
created: 2026-12-25T02:38:55.80615Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T09:25:41.154297Z
closed_by: claude-opus5.6
---

TestGuardedFixtureNormalRun and TestFixtureNormalExitKillsRemainingProcessGroup (bashy tools/bash53suite), message 'controlling terminal belongs to process group N, runner group is M'. Red in the rc.60 comparison run; classified on 2026-12-04 as the test machine (8088b0568cc0), never fixed.

Cause: runFixture wants the runner's group to own the controlling terminal. Under a full run started from a script, go test is in another group than the terminal's foreground group. The sealed Bash gate 86/86 does not use this path and is not affected.

Done when: each of the two tests starts its fixture in a session with a terminal of its own, so it passes with a terminal, without one and with a shared one. No skip.
