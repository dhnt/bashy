---
id: b046031f704c
kind: bug
title: 'bashy agentos: sprint drive tests count the same story repo twice (''story matches 2 repos ... pass --repo'')'
seq: 4973
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T13:18:04.570437Z
assignee: codex-gpt6.3-astra
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T10:00:22.224455Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T10:00:21.083471Z
---

Found 2026-12-21 classifying Sprint 949 story 2c0c0c11 (bashy internal/agentos at 76925b58/255cbeeb); not caused by the agent session: fails in a plain environment too. Tests: TestSprintDriveThreeStoriesStallReworkResumeAndMetrics, TestSprintDriveSecondRejectionReplacesWorker, TestSprintDrivePrepareGateAndUnpreparable, TestSprintDriveIgnoresForeignVerdict, TestSprintDriveQueueModeWithRemoteRunnerAndLane, TestSprintDriveFlowSettingsAndStallStatus. Error (sprint_drive_test.go:669 and the others): bashy [sprint goal add 1 --id g-... --story 08e136ba612d] exited 1: sprint goal add: story "08e136ba612d" matches 2 repos in sprint #1 (repo (08e136ba612d), repo (08e136ba612d)); pass --repo <root>. Fails on macOS and on the Linux gate lane, so not only a /var vs /private/var symlink. Bisect the story-resolution change that started counting one repo twice (repo discovery from tracked roots and submodules).
