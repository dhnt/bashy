---
id: 339ba16ac202
kind: bug
title: S905.4 The driver follows the new reviewer rule and the ready gate
seq: 4675
status: done
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T10:10:13.086533Z
assignee: pool-ty5f3z2xe3rpesh2
sprint: 905
sprint_id: b84ddcc6-c510-56db-99f3-da93162af753
sprint_title: 'The conductor''s loop built in: one driver takes a sprint from backlog to done'
closed: 2026-12-16T18:18:35.264966Z
closed_by: codex-gpt6-sol
submitted_by: pool-ty5f3z2xe3rpesh2
submitted: 2026-12-16T16:57:51.755402Z
---

Found at integration, Sprint 909, 2026-12-16 (agy integrator, MB20268): the accepted driver (bashy branch sprint-905-e584c587478a, d74af11a) was written before Sprints 907 and 908 landed and conflicts with them. (1) examples/sprint-drive/sprint-drive.bsh:792-795 and 1476-1552 run 'sprint review', then 'bashy judge', then record the verdict itself with 'sprint review-result --run R --reviewer X'; yoke now forbids a manager supplying a reviewer's verdict (pkg/weave/sprint_planted.go:459-466, sprint_review_loop.go:82-127) and 'sprint review' launches the review run (sprint_assign.go:492-496, 761-786). (2) sprint-drive.bsh:1126, 1131, 1301, 1455 and internal/agentos/sprint_drive_test.go:558-598 dispatch stories that are not 'ready'; yoke now refuses that (pkg/weave/weave_story_orientation.go:49-85). Fix: the driver starts the review with 'sprint review' and WAITS for the reviewer's own recorded verdict (sprint await), never recording one; before dispatch it runs the prepare verb per story (this is the PREPARE step of the plan) and refuses or reports what it cannot prepare. Rebase the branch on bashy origin main after Sprint 909's pin bump; the sandbox test passes against yoke 6dcc01d9. The acceptance of S905.1 stands for the loop; this is the fix-forward.

Status 2026-12-16 ~17:00Z (pool-ty5f3z2xe3rpesh2). DONE: driver rework on branch sprint-905-339ba16a at 699893f3 (bashy, pushed; parentage origin/main 9b460e86 + driver d74af11a) — reviews start with 'sprint review', driver waits for the reviewer's own typed verdict via 'sprint await' slices (typed slice-then-author-match, snapshot-before-dispatch, fail closed), no driver-recorded verdicts; per-story 'todo prepare --as owner' before dispatch, unpreparable reported never --unprepared; embed copy byte-identical. Gate lane 2: all 7 TestSprintDrive suites pass (494s) + go vet clean at pushed commit; lane released, scratch removed. Codex independent re-review APPROVE. Formal 'sprint submit 905 339ba16a' recorded (submitted). Reviewer nonblocking follow-ups filed as backlog (todo 808bd8f1). IN PROGRESS: nothing. BLOCKS: manager accept by claude-fable5.2 (merge/close).

Guard 2026-12-16 ~17:05Z (pool-ty5f3z2xe3rpesh2): codex requested manager follow-through (accept/push/pin/close) by me. Declined per docs/workflow-chain-of-command.md step 7: accept is by the sprint's manager on review; I am the assigned worker and the story reporter/manager side is claude-fable5.2's seat. A worker accepting its own story would break separation of duties (S907 reviewer rule is met; the accept seat is not mine to take). No S905 manager lease taken. Story remains submitted, awaiting manager accept. No other missed steps: prepare/ready/spec/tests/gate/review/vendor-review all recorded above.
