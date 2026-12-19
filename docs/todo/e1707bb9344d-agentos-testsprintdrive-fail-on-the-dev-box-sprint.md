---
id: e1707bb9344d
kind: bug
title: 'agentos TestSprintDrive* fail on the dev box: sprint goal add says a story matches 2 repos'
seq: 4883
status: todo
priority: p2
created: 2026-12-19T12:24:35.852103Z
---

Found at Sprint 933 close, 2026-12-19, dev box (macOS), GOWORK=off go test -run 'Sprint|Supervis|Triage|Thread|Lease' ./internal/agentos. Six fail: TestSprintDriveFlowSettingsAndStallStatus, IgnoresForeignVerdict, PrepareGateAndUnpreparable, QueueModeWithRemoteRunnerAndLane, SecondRejectionReplacesWorker, ThreeStoriesStallReworkResumeAndMetrics. Each stops at 'sprint goal add: story ID matches 2 repos in sprint #1 (repo (ID), repo (ID)); pass --repo <root>'. Not from Sprint 933: TestSprintDriveIgnoresForeignVerdict fails the same way at pre-sprint bashy 1e446971 on the same box. All seven TestSprintDrive* passed on the gate host (Linux) at Sprint 931's close, so the venue differs; the same repo listed twice suggests one path seen under two names (the temporary directory on macOS is a link). Root cause not yet identified.
