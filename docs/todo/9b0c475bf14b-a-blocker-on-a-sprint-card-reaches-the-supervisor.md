---
id: 9b0c475bf14b
kind: feature
title: 'A blocker on a sprint card reaches the supervisor: sprint wait --for blocked, and the work panel shows it'
seq: 4449
status: done
priority: p1
created: 2026-12-14T23:05:18.045354Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:36:00.677371Z
closed_by: claude-fable5.2
---

Order: with the data story (c2bcb3989fd1); small. Repo: yoke (pkg/weave sprint wait, pkg/board work panel).
Found 2026-12-14 on this sprint: the manager recorded a blocker and yielded its story at 22:25 UTC; the supervisor was waiting with 'sprint wait --for handback' and learned of it 40 minutes later, when the owner asked for status. Owner, same day: the tray and steward chat will replace the terminal session for managing sprints and stories, so the main agent must hear of a stop without a person asking.
Change: 'bashy sprint wait N --for blocked' matches a blocker event or a story yielded with a reason; '--for' accepts a comma list so one wait covers handback,submitted,blocked. A blocker event wakes the reserved reviewer the way a submit does (wakeSprintReviewer). The work panel row for that sprint shows stage blocked and waiting_on supervisor, which lights the existing blocked-runs warning light on /dash/.
Acceptance: tests in pkg/weave for the wait matching a blocker and for the comma list; a pkg/board test that a card with a blocker event yields stage blocked. go test ./pkg/weave/ -run 'Wait' and ./pkg/board/ -run 'Work'.

Reproduced with TestSprintWaitBlocked (-run Wait 6.457s): blocked and handback,submitted,blocked both exit 2 and no reviewer wake. sprintWaitEvent ignores blocker and reasoned yield decisions, --for accepts a single fixed event, and only submit wakes the reviewer. TestWorkPanelBlocked (-run Work 2.716s) returned working/nobody because the work projection lacks that transition.

Wait matching now passes. Notification assertion exposed a fixture error: the unregistered reviewer cannot resolve through bus.SendReview. Seed a live reviewer as TestSprintReviewLoop does. Work tests green in 2.669s.
