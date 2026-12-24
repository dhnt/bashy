---
id: 8755052159a6
kind: bug
title: 'yoke TestWorkerStoryFinalizeIntegration and TestWorkerStoryLaunchClaimsBeforeExecution fail: worker does not submit its committed story'
seq: 5059
status: done
priority: p1
labels:
    - test
    - yoke
    - weave
created: 2026-12-22T12:52:03.806605Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 3
closed: 2026-12-24T03:00:51.182387Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:46.344024Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: both still fail, and so does e32c42cd8d69 with the same symptom: a worker's committed story is not submitted. If it is the product, agents' finished work is not being handed in, so settle that first.

## Original

Fail at yoke 9d3a3f2e on the dev box (2026-12-22), also with every BASHY_* session variable removed and TMPDIR=/tmp/rt. Listed among the 34 tests of 9f369f533538 (broad, unscoped); this story takes only these two.

weave_worker_story_test.go:214: finalize did not submit committed story.
weave_worker_story_test.go:269: normal wrapper failed to submit story: Flag --issue has been deprecated, use --run: a weave queue item is a run (one agent x one issue); bashy issue is now the issue register.

First lead: the test's worker wrapper still calls the deprecated --issue spelling; check whether the deprecation warning, or a behaviour change behind it, makes submit fail (test defect) or whether submit itself regressed (product defect). Same symptom family as TestResumeHandoffLaunchAndRollback (e32c42cd8d69: replacement did not submit its committed story).

Done when: cause recorded here; both tests pass on the dev box and the Linux gate lane; go test ./pkg/weave/ shows no other change by name.
