---
id: 50f053a75af2
kind: bug
title: S864 S1 Commit attribution accepts prior story holders and the sprint conductor (no false bypass after a takeover)
seq: 4378
status: done
priority: p1
created: 2026-12-14T12:39:53.353587Z
assignee: codex-11edd02d
sprint: 864
sprint_id: d94163af-a8fc-52b1-bacd-8629387ee3aa
sprint_title: No false bypasses; work and mail outlive the seat
closed: 2026-12-14T13:45:01.880973Z
closed_by: codex-11edd02d
---

Spec: docs/sprint-864-master-execution-plan.md S1. Root cause: yoke/pkg/weave/sprint_commit_attribution.go compares a commit's Agent identity with the story's CURRENT assignee, at commit time and again in the pushed-commit scan; a story that changes hands after a commit (worker run, then conductor force-claim to review and merge) makes the scan flag correct commits. Sprint 863 thread: 3 of 4 bypass entries were this. Fix: accept current assignee, any identity that held the story (claim events on the sprint thread), or the sprint's conductor (lease holder). Still flag: no Agent trailer (identity unknown) and identities that never held the story; must mode still refuses. Tests named TestSprintCommitAttribution* as listed in the plan, each failing without the change. Targeted tests only: go test ./pkg/weave -run TestSprintCommitAttribution. No VMs or containers on the dev box.
