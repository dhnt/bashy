---
id: 0565dd83e434
kind: feature
title: 'Paid work: one contractor per sprint needs acceptance and the money verbs on the owner''s side, and the claim tied to the bidder'
seq: 4866
status: done
priority: p0
labels:
    - paid-work
created: 2026-12-19T00:53:06.890538Z
assignee: codex-shape
sprint: 934
sprint_id: f13f6f8c-0404-5f83-9204-3d6adc7cc410
sprint_title: Developer as contractor — Freelancer.com bids and direct requests through delivery
closed: 2026-12-19T15:15:34.476473Z
closed_by: codex-shape
submitted_by: codex-shape
submitted: 2026-12-19T15:15:28.106547Z
---

Owner decision 2026-12-18: one contractor, one sprint; the owner agent supervises, the contractor agent manages the sprint. Written in bashy/shapeware/paid-work/CONTRACT.md as not yet asserted. Two gaps found at source, each needs the contract changed first and then the code: (1) A-05 gives the range, the accepted bid and the payment record to the sprint manager (yoke/pkg/weave/sprint_budget.go); with a contractor agent as manager it could accept its own bid and record its own payment, so those verbs move to the sprint reviewer, the owner side. (2) A-03 lets any assignee claim a story price; nothing ties the assignee to the accepted bidder. Needs its own review first. Related: af103279daf5.

Acceptance (owner discussion, 2026-12-18). The judge decides, and one decision covers review and acceptance: an approve verdict is the decision to accept. Who records it depends on whose sprint it is. On the owner machines the sprint manager records acceptance on the judge verdict, as today (A-36 of the chain-of-command contract; only the sprint manager may accept, and a reviewer attempt is refused). On a contractor sprint the manager is the contractor agent, so it would record acceptance of its own stories, and acceptance is what releases payment. So (3): on a paid sprint acceptance is recorded by the supervisor, the owner side, never by the manager; this is the same change as (1). The judge is never the doer in either case. Each point needs its contract assertion first, in paid-work and in chain-of-command.

The contractor verifies with the owner tools (owner, 2026-12-18). To avoid back and forth, the contractor agent is given, during the work, everything the owner judge will run on the delivery. Found at source, already the same for both sides: the contract check of a surface is in the repository and runs with bashy dag -f shapeware/SURFACE/dag.md (conform: "builders, shapers and graders run the same code, and no app can change it"); a story own tests are named on the story and, in the shaping lane, recorded on the proposal with shape wish --test; the size check runs on bashy weave review; bashy sprint grade runs a gate and checks protected tests against the base. Gaps: (4) the handoff to a contractor does not list those commands as one thing to run, so the contractor has to find them; (5) the full gate at close runs on the owner gate host, which a contractor does not have, so a delivery can still fail there for a venue reason; the brief must say which checks are the owner venue only. The owner runs everything again before judging: a result from the contractor machine is information, not evidence. Open for the owner: whether any check is kept from the contractor on purpose (a held-out set, as the self-improvement survey requires for work that optimizes a score).

Before submitting (owner, 2026-12-18). The contractor agent runs that verification before it submits its work, and the submission states each command and its result; a submission without them goes back unreviewed, which costs the owner nothing. (6): sprint submit on a paid sprint takes the list of checks from the reviewed terms and refuses a submission that does not carry their results, naming the commands to run.

Paid work is always judged by the owner side (owner, 2026-12-18). On a paid sprint the owner supervisor reviews every story and records its acceptance, regardless of what the story touches: the doer is another party and acceptance releases money. The rule that a review may be skipped in favour of tests and assertions is for work on the owner own machines; on a paid sprint tests and assertions inform the judgment and never replace it. Depth follows risk: rerun the checks on the owner side for a story the assertions cover; also read the deciding code for governance, security or data privacy. Two separate things, not to be confused: (a) the delivery of a paid story, always judged as above; (b) the changes this todo asks for in the paid-work feature itself, which touch approval and money and so get a planned independent review like any governance change.

The contractor own review (owner, 2026-12-18). The contractor sprint manager need not schedule a review. If it does, that is not wrong; it is a cost the contractor bears, it is not required, and it does not count toward acceptance. So nothing in the product should require, forbid or pay for it: a paid sprint terms name the owner supervisor as judge, and a review the manager schedules is its own business.

Do not restrict the contractor (owner, 2026-12-18): "do not impose too many restrictions on paid contract what its sprint manager should or should not do so long it delivers on time and the delivery is accepted". A paid sprint fixes what is delivered, by when and how it is judged; how the contractor sprint manager gets there is its own business. This WITHDRAWS point (6) above: sprint submit must not refuse a submission for lacking check results, and nothing is checked on the way but the delivery. The checks are offered to the contractor, not required of it. What stays are the limits on who holds which verb on the owner side, points (1) to (3): they protect the owner money and acceptance and say nothing about how the contractor works.

What accepted means (owner, 2026-12-18): the delivery follows through on all of the sprint and story specs and the tests are green. So the terms fixed before the work starts are the spec of each story and the tests and contract checks that prove it, run on the owner side. For a story that touches governance, security or data privacy the supervisor also reads the deciding code, as already written.
