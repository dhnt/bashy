---
id: ace2c1fc5282
kind: bug
title: 'Standalone tools link rclone and the todo store through pkg/flagwish: 16 dependency tests are red'
seq: 1798146021
status: done
priority: p1
labels:
    - test
    - yoke
created: 2026-12-25T01:27:12.060724Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T07:55:22.768473Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T07:55:22.127064Z
---

TestStandaloneHelpAndDeps in 15 packages of optional and TestOtelHelpServeAndDeps in optional/otel of the bashy repository are red, on the old and the new yoke pin: 'cal links external command package: yoke/external/gitscm' (also notrack, rclone). Cause: each yoke/cmds tool imports pkg/flagwish, which imports pkg/feedback, and that pulls pkg/todo (gitscm) and pkg/bus, pkg/social, pkg/feed/rclonestore (rclone, notrack). So a small tool carries the whole of them. Fix in yoke: flagwish only writes the count; the way to pkg/feedback goes through a function that the bashy front door sets. Then the tests pass as they are; do not change the allow list.

A seventeenth, TestStandaloneHelpAndDeps in yoke/fetch, is red for another reason: `fetch` links its own part `yoke/cmds/fetch/agentwire`, which the test takes for another command. That one is a gap in the test's rule.
