---
id: fc3c523bdbe2
kind: bug
title: 'yoke shape submit: an operator can no longer link a sprint story (refused at commit attribution since 75bc9128)'
seq: 5139
status: todo
priority: p1
labels:
    - yoke
reporter: zcode-glm-5.4
created: 2026-12-24T00:16:05.547542Z
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
---

Found by zcode-glm-5.4 on 2026-12-24 while fixing story d4c4681bba1f at yoke ac800ad8. That story changes tests only, so this is reported, not changed.

What broke: `POST /api/shape/<app>/submit` with a story is operator-only (handleShapeSubmit: "linking a story requires an operator session"). Since yoke 75bc9128 (Sprint #926, story 4a9a84defd87, 2026-12-17) Service.Submit claims the story for the submitter before the proposal is written (ClaimShapeSubmissionStory). proposalMessage then calls weave.ShapeAgentAttribution(creator, item), which for an assigned story on a sprint requires the creator to resolve as a registered agent that matches the assignee.

Why no real operator can pass it: an operator is a person. The actor is os:<user>, or cloud:<email> for a named cloud operator. ShapeOptions.Actor could name an agent, but no serve path sets it. Nothing registers a person's os: principal as an agent, and ShapeAgentAttribution refuses a registered person as well ("a person is not relabeled as an agent"). Every story-linked submission by an operator is refused 409:

    submission refused: commit attribution: shaping creator "os:<user>" does not supply the registered agent attribution required by story assignee "os:<user>"

Before 75bc9128 the same request succeeded, without recording the assignee (the gap that commit fixed). The fix closed the only path that uses it.

Side effect: the claim is saved before attribution runs, so a refused submission leaves the story assigned to the operator.

Evidence:
- Bisect by run: TestShapeSubmitOperatorCanSelectStory (pkg/webconsole) passes at 75bc9128^ and fails from 75bc9128 to ac800ad8.
- With sprint 564's card in its store it still fails with the message above.
- It passes only when a fleet agent named exactly like the operator's principal ("os:test-operator") is registered. Scratch experiment, not committed.
- 75bc9128's own test, TestSubmitStoryAndFailureBoundaries (pkg/shape), submits as a registered agent ("tester") through Service.Submit directly, so it never met this case.

Class: product defect (regression). Not confirmed by the code's owner.

Where the cause lives is the owner's call. Two candidates: ShapeAgentAttribution's agent-only rule for an assigned story, where sprintCommitIdentityMatches already matches a person assignee verbatim; or claiming the story only for an agent submitter. The webconsole test must not hide this by registering the operator as an agent.
