---
id: eae73ba9eff4
kind: bug
title: 'Reviewer cannot accept after sprint take: the session identity is an instance id, not the reserved reviewer name'
seq: 4448
status: done
priority: p1
created: 2026-12-14T22:12:04.289853Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:35:52.880805Z
closed_by: claude-fable5.2
---

Order: with story 1 (independent). Repo: yoke (pkg/weave/sprint_review_loop.go, requireSprintReviewer).
Found 2026-12-14 on Sprint 850. After 'sprint handoff N --to WORKER --reviewer NAME', the reviewer ran 'sprint take N --owner NAME' and 'sprint accept' five times and was refused with 'independent review required by NAME; handoff with ... then the reviewer must run sprint take'. The fix in that message had been followed. Cause as read from the code, to be confirmed with a failing test first: weaveConductorIdentity returns the session's instance id (claude-XXXXXXXX), which is compared with the reviewer name; the take recorded the lease under the name. Exporting BASHY_AGENT=NAME made accept work.
Second symptom, same run: 'sprint handoff' printed 'read them first: bashy bus pending --as NAME' and did not release the lease, with exit status and last line easy to read as success.
Change: a session that took the seat as NAME under 'sprint take --owner NAME' is NAME for accept and end (resolve the actor through the lease it holds or the role holder, as sprintReviewerHolder does for the seat). When the check still fails, the error names the actual cause (identity found, identity wanted) and the command that fixes it. Handoff refused for pending mail exits non-zero and says the lease was not released.
Acceptance: a test that does handoff with a reviewer, take as that reviewer from a session with an instance identity, accept: passes with no environment variable; a test for the refused handoff's exit status and message. go test ./pkg/weave/ -run 'Reviewer|Handoff'.

Confirmed product defect on 78ce6da9423c. Reviewer|Handoff red (exit 1, 12.924s). TestReviewerTakesSeatFromInstance reproduced false bypass and rejection after take. requireSprintReviewer and authorizeSprintLeaseToken compare the instance handle directly to the named holder despite matching lease UUID/session. TestHandoffPendingMailKeepsLease confirmed exit 1 and lease retention already work. sprintUnansweredGate omits lease retention from its diagnostic.
