---
id: 24380a8d8df7
kind: bug
title: A review verdict recorded before the story's submission is not counted at accept, though the rule is review before push
seq: 4933
status: todo
priority: p1
created: 2026-12-20T11:36:41.985999Z
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
---

Seen 2026-12-19 on Sprint 936: the supervisor recorded its approval, the manager then submitted, and sprint accept found no verdict; the supervisor recorded it a second time. The verdict scan in sprint_review_loop.go looks backward only to the last submit. Either count a verdict on the same candidate recorded before submit, or say in the skill that the verdict is recorded after the submission.

## Root cause and options, 2026-12-21 (for the supervisor's choice before code)

At source (yoke 238fd403), `pkg/weave/sprint_review_loop.go` `requireSprintReviewer` walks the story thread backward from the newest entry and stops at the latest submit (`submitsStory`) or at a delivery-round boundary (claim, take, yield, reject; `storyDeliveryBoundary`). A review verdict written before the submit is therefore never seen at accept. The comment states it as the design: "A verdict belongs only to the delivery preceding it in the locked thread."

Why the stop exists: nothing in the thread names the candidate. A submit carries free text; a verdict (`sprintReviewVerdict`) carries vendor, verdict and an optional review run, but no commit. Stopping at the submit is what guarantees that a verdict reviewed what was then submitted. Simply not stopping would let an approval of an earlier state count for a later, changed candidate.

Options:
1. **Bind both to the candidate.** `sprint submit` records the candidate commit (the `--commit` of the submission, or `repo@sha` parsed from the evidence), and `sprint review-result` records the commit reviewed. At accept, a verdict counts when its commit equals the submitted one, before or after the submit, within the delivery round. A mismatch is refused with the fix: review the submitted commit. This honours "review before push" without weakening the guarantee. It needs two small record fields and an argument, with tests: before-submit same commit is accepted; before-submit different commit is refused; after-submit is unchanged; request-changes still wins.
2. **Within the round, before the first submit only.** A verdict recorded after the round's boundary and before its first and only submit counts. This is smaller, but it cannot detect code changed between the review and the submit, so the guarantee becomes a convention.
3. **Documentation only.** The supervisor and conductor skills say the verdict is recorded after the submission. No code, but it contradicts the owner's order "review before push".

Recommendation: **option 1**. It is the only one that keeps "a verdict reviews exactly what is accepted" and also allows the owner's review-before-push order. It is about two record fields, one check and four tests, in yoke `pkg/weave`; the spec (skill text and contract, if the sprint surface has one) changes first.
