---
id: d4c4681bba1f
kind: bug
title: 'yoke webconsole: three tests are red on every host'
seq: 5135
status: done
priority: p1
labels:
    - yoke
created: 2026-12-23T23:24:37.786236Z
assignee: zcode-glm-5.4
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
points: 2
closed: 2026-12-24T06:55:30.515554Z
closed_by: claude-44adbcd5
submitted_by: zcode-glm-5.4
submitted: 2026-12-24T01:10:49.580714Z
---

Owner, 2026-12-23: file it and have zcode fix it. Found by zcode-glm-5.4 at yoke ac800ad8 during Sprint 968; the same with no change applied. Part of the wider list in 9f369f533538.

Class: test defect for two of the three. The third was a fixture gap over a product defect (todo fc3c523bdbe2), fixed on the owner's decision.

1. TestRepairPipeline and TestWebconsoleOutOfScopeWishQueuesOnOwnerAndCoOwnerDecides never opt in to unattended shaping. yoke 5662b92a (2026-12-17) made it opt-in.
2. TestShapeSubmitOperatorCanSelectStory names sprint 564 but never creates its card in the isolated store its helper sets up. The claim became strict between 2026-12-15 and 2026-12-19. The sibling test in pkg/shape has that fixture.

Fix, tests only:
- The first two opt in inside the test's own fake home. The product default stays opt-in: one assertion that without the opt-in the same request is refused.
- The third creates sprint 564's card in its isolated store, the way the pkg/shape sibling does. The strict claim stays as it is.
- No product change, no skip, no known-failures entry. If a cause turns out to be a product defect, stop and say so.

Done when the three pass on the dev box and the Linux gate lane, and go test ./pkg/webconsole/ shows no other change by name.

## Root cause (zcode-glm-5.4, 2026-12-24, recorded before any change)

Venue: yoke ac800ad8 on the dev box (darwin/arm64, go1.27.5), `go test ./pkg/webconsole/ -count=1 -run` by exact name. All three fail by name; the symptoms match the report (fix/add/fail; the ledgers at lines 345 and 350; 409 at line 215).

Bisect, by run in detached worktrees at each parent (nothing else differs):

| commit | TestRepairPipeline | TestWebconsoleOutOfScopeWishQueuesOnOwnerAndCoOwnerDecides | TestShapeSubmitOperatorCanSelectStory |
|---|---|---|---|
| 29492384 = 5662b92a^ | pass | pass | pass |
| e56bee25 = 75bc9128^ | fail (fix, add, fail) | fail | pass |
| ac800ad8 (base) | fail (fix, add, fail) | fail | fail (409) |

None of the three test files changed after 2026-12-12; both product commits landed on 2026-12-17 without them.

1. TestRepairPipeline: test defect. 5662b92a (Sprint #917, fa6291157c07) turned `state.AutoEnabled` from on-unless-`auto.off` into off-unless-`auto.on`, and taught its sibling tests to call `state.SetAuto(home, true)`. `repairFixture` was not among them. With no `auto.on` in the fake home, `repairIncident` opens the incident store with limit 0 and returns at the exhausted check before the first attempt, so the incident stays `repairing` with no attempts. That residue is the designed off-state record, not a defect: capture files the incident and a repair proposal and starts no repair (TestIncidentFilesAndProposesRepairWhileAutoOff, same commit). The test calls `repairIncident` directly, past the capture-side gate, so it needs its own opt-in.
2. TestWebconsoleOutOfScopeWishQueuesOnOwnerAndCoOwnerDecides: test defect, same commit and same missing opt-in. Every assertion up to the history view passes. The test then reports an incident itself (line 303, as the owner, on the revision C's wish activated). With automation off, `logTrigger` logs `refusal/off` where it used to log nothing; `Fold` gives that line to the problem active at that revision, and because a refusal carries no candidate it lands on C's last attempt, where the field copy replaces the principal with the reporter's. Neither ledger then names cloud:c@example.test. With the opt-in no refusal is written for it (the report is offline, so external, never repaired either way).
3. TestShapeSubmitOperatorCanSelectStory: a fixture gap over a product defect. Reported and stopped first (2026-12-24); fixed on the owner's decision the same day.

   The fixture gap: 75bc9128 (Sprint #926, 4a9a84defd87) routed an explicit story submission through the ordinary sprint claim (`ClaimShapeSubmissionStory`), which refuses a story whose sprint card is not in the sprint store. It added that card to the pkg/shape sibling TestSubmitStoryAndFailureBoundaries and not here.

   The defect the card uncovered: the claim assigns the story to the submitter, and `proposalMessage` then calls `weave.ShapeAgentAttribution`, which required the creator of an assigned sprint story to be a registered agent. Over HTTP only an operator session may link a story, and an operator is a person (actor `os:<user>`): no serve path sets a shape Actor, nothing registers a person's os: principal as an agent, and a registered person was refused too. Every operator's story-linked submission was refused 409; before 75bc9128 it succeeded without recording the assignee. Proven by run: with the card the test still failed with that message and passed only when a fleet agent named exactly "os:test-operator" was registered (scratch experiment, reverted, never committed).

   The decision: a person who is exactly the assignee submits with no agent attribution, every other mismatch stays refused, a refused submission leaves no claim. Delivered in yoke 9899c8e0; the record is on fc3c523bdbe2.

One further finding is adjacent and not a cause: with automation off, that refusal line rewrites the attempt's author in the ledger to the reporter's, so ledger and history disagree on who made a change. Filed separately as todo 39e47310; not changed here.

## Delivery (zcode-glm-5.4, 2026-12-24)

Branch sprint-968-d4c4681b-three-red-tests, rebased onto b998cf5e (origin/main at 2026-12-24), not pushed. First delivered on ac800ad8 as c083072b, 284a3a94, 9899c8e0 and 315c4bcc; the patch is identical (same patch-id):
- 15f666b2: tests 1 and 2 opt in inside their own fake homes, each with one assertion that without the opt-in the same request is refused (TestRepairPipelineRefusedWithoutOptIn; in the owner-queue test, a repairable incident fails at once, starts no repair and has its refusal on the decision log).
- a219f51c: test 3 has its sprint 564 card.
- f3f61b27: the product fix for fc3c523bdbe2, which is what lets test 3 pass.
- 79e812b5: the other 13 red TestRepair* tests get the same opt-in (they shared cause 1). TestRepairLimitResolution also read the switch from the real Bashy home and now has an isolated BASHY_HOME. TestRepairMaxAttemptsZero and TestRepairCancelledStopsLoop were green only because the switch was off; they opt in too and still pass.

Fresh runs on the dev box at head 79e812b5:
- The three, by exact name: pass. All 23 TestRepair* tests pass.
- `go test ./pkg/webconsole/ -count=1`, by name from b998cf5e: failing 18 against 2. The two left (TestAppTidySupportWindow, TestDashboardControlsOwner) fail for other reasons and are untouched. Nothing enters the set.
- `go test ./pkg/weave/` and `go test ./pkg/shape/`, by name against b998cf5e: no change (22 and 1 failing before and after, none touched).

Not run: the Linux gate lane (the gate host is held by sprint 956).
