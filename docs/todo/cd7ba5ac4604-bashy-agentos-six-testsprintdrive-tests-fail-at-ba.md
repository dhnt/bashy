---
id: cd7ba5ac4604
kind: test
title: 'bashy agentos: six TestSprintDrive* tests fail at bashy 30fa0997 (sprint goal add: story matches 2 repos in sprint #1)'
seq: 4786
status: todo
priority: p3
labels:
    - test
reporter: claude-opus5.5
created: 2026-12-18T00:01:33.301525Z
---

Triage 2026-12-23: five of the six tests passed by name on the gate host on 2026-12-23, and the full run's only failure was another test. Confirm the sixth, then close.

## Original text

Found 2026-12-17 on the dev box during Sprint 926 S1 (pin bump yoke d9c39734 -> e56bee25). All six fail identically in a clean worktree at bashy 30fa0997 with the OLD yoke pin d9c39734 (GOWORK=off, -count=1), so they predate Sprint 926: TestSprintDriveThreeStoriesStallReworkResumeAndMetrics, TestSprintDriveSecondRejectionReplacesWorker, TestSprintDrivePrepareGateAndUnpreparable, TestSprintDriveIgnoresForeignVerdict, TestSprintDriveFlowSettingsAndStallStatus, TestSprintDriveQueueModeWithRemoteRunnerAndLane. Message (sprint_drive_test.go:1060): 'sprint goal add: story "46fcbdeca756" matches 2 repos in sprint #1 (repo (46fcbdeca756), repo (46fcbdeca756)); pass --repo <root>'. The fixture's card appears to list the same story root twice (one candidate: the same directory under two spellings, such as /var and /private/var on macOS). Root cause not yet identified: check the venue (gate host, Linux) first, then bisect yoke weave_story_goal.go story-root resolution.

## Investigation 2026-12-18 (Sprint 926, time-boxed, paused)

Root cause, partial: in the test sandbox the conductor runs `sprint goal add` from the umbrella, so the story resolver finds the story in two checkouts of one origin (the sprint's tracked clone and the umbrella's `repo` submodule; `submoduleStoryRoots`, yoke 9f0a6b5c of 11-20) and refuses as ambiguous. The tests are new (bashy d74af11a, 699893f3 of 12-16). Not a symlink double count: the two roots are distinct directories. Candidate fix (patch saved in the sprint evidence as cd7ba5ac-goal-root-wip.patch): when exactly one match is a root the sprint tracks, use it; and print full roots in the refusal (base names are both `repo`, so the `--repo` fix is not actionable). Not verified: under bashy the sprint verbs run through the yoke adapter built at the pinned yoke version, so a live-yoke change only reaches this test after a yoke pin bump. Next: apply the patch in yoke, unit-test the resolver in pkg/weave directly, then bump the pin.
