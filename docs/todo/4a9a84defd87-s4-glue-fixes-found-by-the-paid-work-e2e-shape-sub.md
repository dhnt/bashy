---
id: 4a9a84defd87
kind: bug
title: S4 Glue fixes found by the paid-work e2e (shape submit --story claims the story; job listing; invitation link)
seq: 4783
status: done
priority: p2
reporter: claude-opus5.5
created: 2026-12-17T23:34:49.822445Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T00:39:06.866135Z
closed_by: claude-opus5.5
submitted_by: claude-opus5.5
submitted: 2026-12-18T00:38:39.890735Z
---

Plan docs/plan-paid-work-workflow-e2e.md, story S4. Small glue fixes the paid-work workflow needs; root cause first for each, recorded in the commit message, one test per fix. Scope is (a) only, plus (b) and (c) if they are one-line pointers; nothing else.

(a) `bashy shape submit APP REV --story ID` links a shaped change to a story but does not record who did it on the story, so `bashy sprint budget show N` (yoke pkg/weave/sprint_budget.go) shows nothing committed and `bashy sprint budget claim` refuses the contributor ("only its assignee claims it"). Wanted: when submit carries --story and the story is unassigned, the story's assignee becomes the submitting member's name, recorded the same way `bashy sprint claim` records it (yoke pkg/weave/weave_story_claim.go claimSprintStory), with a thread note; a story held by someone else is not taken (refused with the fix: `bashy sprint yield`). Entry point: bashy/internal/agentos/shape.go (submit verb, Story field) -> find where the Story is handled (bashy internal/agentos or yoke pkg/shape). If the change belongs in yoke, make it in the yoke checkout and say so; do not fake it in bashy.
(b) Only if trivial: `bashy member invite` cannot carry a reference; leave invite unchanged and instead make bashy/examples/paid-work/paid-work.bsh `job award` print the contributor page pointer (CONTRIBUTING.md of dhnt/bashy) in its output. Skip if paid-work.bsh is being edited by S3b at the same time; then note it on the story.
(c) Not in this story: a job listing kind in the directory (file a todo if needed).
Rules: Go; no podman, containers or VM on this machine; tests with fakes only; commit trailers Sprint: #926 / Story: #4783 / Story-ID: 4a9a84defd87.
Verify: go build -o /dev/null ./cmd/bashy && go test -count=1 of each package you touched (GOWORK=off for bashy).

S4 root cause: yoke Service.Submit records shape provenance and LinkShapeSubmission assigns review status/run, but neither records Assignee; budget committed and claim read Assignee. Fix in yoke using sprint claim persistence and thread. Optional award pointer skipped because S3b is active; conductor notified. Directory job kind remains outside S4.

Delivery: yoke 75bc9128. TestSubmitStoryAndFailureBoundaries covers assignment, assigned status, one thread note across retries, and refusal of another holder with sprint yield. PASS: focused regression; existing TestSprintBudget*, TestLinkShapeSubmission*, TestStoryClaim*; bashy build both GOWORK=off and against the workspace; Windows and Linux vet of pkg/shape and pkg/weave; staged public scrub gate.

Full package gate is not green. Shape rerun with WEAVE_ISSUE and WEAVE_STORY removed leaves TestProfilePageVerifyRefusesCandidateFixtures/invalid_card (paired management read failed), reproduced against unchanged e56bee25 through a Go overlay. Initial run also hit disk exhaustion and inherited WEAVE_ISSUE in ordinary-submission tests; those cleared on rerun. Weave completed in 370.539s with manager-identity failures in accept/end fixtures and TestWeaveCaptureRedactsLogAndReturnedText (non-PTY startup code 3); these remain for the conductor's isolated gate, not S4 repairs. Initial extra build/vet disk exhaustion cleared after temporary build space was released; sequential retries passed. No push, branch switch, or merge performed; conductor must publish yoke and update consumer pins when integrating.

Manager check (main checkout, yoke 75bc9128): pkg/weave full PASS (292s); pkg/shape only TestProfilePageVerifyRefusesCandidateFixtures red, a known pre-existing red (Sprint 921 handoff). The weave failures the worker saw came from its run environment (manager identity, non-PTY), not from S4. Pushed yoke 75bc9128; bashy pins moved.
