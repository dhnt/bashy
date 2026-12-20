---
id: e32c42cd8d69
kind: bug
title: 'yoke TestResumeHandoffLaunchAndRollback fails inside an agent session: inherited agent env leaks into the test'
seq: 4924
status: todo
priority: p3
labels:
    - test
reporter: pool-cpyrvqfmzydyuqnu
created: 2026-12-20T04:33:49.84828Z
---

Seen 2026-12-20 during Sprint 936 on the dev box: TestResumeHandoffLaunchAndRollback/{story-success,killed-story-success} fail ('replacement did not submit its committed story') at yoke 3234dec2 and later when run from an agent session, and pass under env -i with only HOME/PATH/GO* set. Test defect (environment isolation), not product: the test should clear the session's BASHY_*/CLAUDE*/CODEX*/AI_AGENT/WEAVE_* variables itself. Gate lane runs pass.
