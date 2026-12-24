---
id: e32c42cd8d69
kind: bug
title: 'yoke TestResumeHandoffLaunchAndRollback fails inside an agent session: inherited agent env leaks into the test'
seq: 4924
status: done
priority: p1
labels:
    - test
reporter: pool-cpyrvqfmzydyuqnu
created: 2026-12-20T04:33:49.84828Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:56.099876Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:46.647738Z
---

MVP: same symptom as 8755052159a6; do them together. Clearing BASHY_* alone was not enough.

## Original

Seen 2026-12-20 during Sprint 936 on the dev box: TestResumeHandoffLaunchAndRollback/{story-success,killed-story-success} fail ('replacement did not submit its committed story') at yoke 3234dec2 and later when run from an agent session, and pass under env -i with only HOME/PATH/GO* set. Test defect (environment isolation), not product: the test should clear the session's BASHY_*/CLAUDE*/CODEX*/AI_AGENT/WEAVE_* variables itself. Gate lane runs pass.

2026-12-22 (Sprint 957): still fails at yoke 9d3a3f2e on the dev box, AND with the session's BASHY_* variables removed (env -u for each BASHY_* set by the claude session; TMPDIR=/tmp/rt). So clearing the inherited agent env is not sufficient on its own: record what else differs from the passing env -i run (CLAUDE*/CODEX*/AI_AGENT/WEAVE_* were still set in this run, HOME was real). The sibling tests TestWorkerStoryFinalizeIntegration / TestWorkerStoryLaunchClaimsBeforeExecution fail in the same run (story filed separately on this sprint).
