---
id: a906fb64f16a
kind: bug
title: 'yoke atlas TestCensusCoversEveryPackage fails on main: pkg/hostguard has no census entry'
seq: 1798146033
status: done
priority: p2
labels:
    - yoke
    - test
created: 2026-12-25T02:38:55.471528Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T07:15:17.207495Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T07:15:16.589655Z
---

Red in rc.60 and on current main, every run, on Linux and on a Mac.

Root cause: pkg/hostguard was added without the line in pkg/atlas/packages.go that says what each package is for. The same miss happened at least three times before (32595992084b, fa4742dd83db, f85bd0fcc15d): the test only runs in the full suite, after the merge.

Done when: the entry is there and the test passes. The pre-commit or submit check of yoke runs this one test, so a new package without an entry is refused before the merge.
