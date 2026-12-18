---
id: cd7ba5ac4604
kind: test
title: 'bashy agentos: six TestSprintDrive* tests fail at bashy 30fa0997 (sprint goal add: story matches 2 repos in sprint #1)'
seq: 4786
status: todo
priority: p2
labels:
    - test
reporter: claude-opus5.5
created: 2026-12-18T00:01:33.301525Z
---

Found 2026-12-17 on the dev box during Sprint 926 S1 (pin bump yoke d9c39734 -> e56bee25). All six fail identically in a clean worktree at bashy 30fa0997 with the OLD yoke pin d9c39734 (GOWORK=off, -count=1), so they predate Sprint 926: TestSprintDriveThreeStoriesStallReworkResumeAndMetrics, TestSprintDriveSecondRejectionReplacesWorker, TestSprintDrivePrepareGateAndUnpreparable, TestSprintDriveIgnoresForeignVerdict, TestSprintDriveFlowSettingsAndStallStatus, TestSprintDriveQueueModeWithRemoteRunnerAndLane. Message (sprint_drive_test.go:1060): 'sprint goal add: story "46fcbdeca756" matches 2 repos in sprint #1 (repo (46fcbdeca756), repo (46fcbdeca756)); pass --repo <root>'. The fixture's card appears to list the same story root twice (one candidate: the same directory under two spellings, such as /var and /private/var on macOS). Root cause not yet identified: check the venue (gate host, Linux) first, then bisect yoke weave_story_goal.go story-root resolution.
