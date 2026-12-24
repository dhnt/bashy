---
id: fc3c523bdbe2
kind: bug
title: 'yoke shape submit: an operator can no longer link a sprint story (refused at commit attribution since 75bc9128)'
seq: 5139
status: done
priority: p1
labels:
    - yoke
reporter: zcode-glm-5.4
created: 2026-12-24T00:16:05.547542Z
assignee: zcode-glm-5.4
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
closed: 2026-12-24T06:55:32.427137Z
closed_by: claude-44adbcd5
submitted_by: zcode-glm-5.4
submitted: 2026-12-24T01:10:55.772353Z
---

Found by zcode-glm-5.4 on 2026-12-24 while fixing story d4c4681bba1f at yoke ac800ad8. Reported first as a blocker; fixed the same day on the owner's decision.

What broke: `POST /api/shape/<app>/submit` with a story is operator-only (handleShapeSubmit: "linking a story requires an operator session"). Since yoke 75bc9128 (Sprint #926, story 4a9a84defd87, 2026-12-17) Service.Submit claims the story for the submitter before the proposal is written (ClaimShapeSubmissionStory). proposalMessage then calls weave.ShapeAgentAttribution(creator, item), which for an assigned story on a sprint required the creator to resolve as a registered agent that matches the assignee.

Why no real operator could pass it: an operator is a person. The actor is os:<user>, or cloud:<email> for a named cloud operator. ShapeOptions.Actor could name an agent, but no serve path sets it. Nothing registers a person's os: principal as an agent, and ShapeAgentAttribution refused a registered person as well ("a person is not relabeled as an agent"). Every story-linked submission by an operator was refused 409:

    submission refused: commit attribution: shaping creator "os:<user>" does not supply the registered agent attribution required by story assignee "os:<user>"

Before 75bc9128 the same request succeeded, without recording the assignee (the gap that commit fixed). The fix closed the only path that uses it.

Side effect: the claim was saved before attribution ran, so a refused submission left the story assigned to the operator.

Evidence:
- Bisect by run: TestShapeSubmitOperatorCanSelectStory (pkg/webconsole) passes at 75bc9128^ and failed from 75bc9128 to ac800ad8.
- With sprint 564's card in its store it still failed with the message above.
- It passed only when a fleet agent named exactly like the operator's principal ("os:test-operator") was registered. Scratch experiment, reverted, never committed.
- 75bc9128's own test, TestSubmitStoryAndFailureBoundaries (pkg/shape), submits as a registered agent ("tester") through Service.Submit directly, so it never met this case.

## Fix (zcode-glm-5.4, 2026-12-24): yoke f3f61b27

First delivered as 9899c8e0 on ac800ad8; rebased onto b998cf5e with the same patch (same patch-id), on branch sprint-968-d4c4681b-three-red-tests.

Owner's decision: a person who is exactly the assignee may submit with no agent attribution; every other mismatch stays refused; a refused submission leaves no claim.

- pkg/weave/weave_shape_commit.go, ShapeAgentAttribution: the agent rule is unchanged. A creator who is not an agent (a registered person, or an os: or cloud: principal) matches an assigned story only by being exactly the assignee, `item.Assignee == creator`, and returns no attribution, so the proposal carries no Agent trailer. Everything else is refused as before; the refusal now names the fix.
- pkg/shape/submit.go, Service.Submit: an unassigned story is checked as the claim would leave it (assignee = the submitter) before the claim, so a refusal has no claim to undo. A held story is left to the claim, which refuses it with its own "held by" message; a replay by the holder never creates a claim.

Red first, then green: TestShapeAgentAttributionPersonWhoIsAssignee (pkg/weave: a registered person and an os: principal as their own assignee pass with no attribution; another person, the same person under an alias, and an agent as assignee are refused; an agent does not accept a person as assignee; the person's proposal with no Agent trailer passes the delivery check), TestSubmitPersonWhoIsAssigneeNeedsNoAgent and TestSubmitRefusedAttributionLeavesNoClaim (pkg/shape), and the end-to-end TestShapeSubmitOperatorCanSelectStory passes with no invented agent. By name over pkg/weave and pkg/shape, nothing leaves or enters the failing set.

Not changed, for the owner to weigh: the general commit-message guard (sprintCommitAttribution, must mode) asks for `Agent: <name>` verbatim on a person's held story, and this proposal carries none by the decision above. If that guard is ever run over a person's shape proposal, it will flag it.

Remaining: the Linux gate lane has not run (the gate host is held by sprint 956).
