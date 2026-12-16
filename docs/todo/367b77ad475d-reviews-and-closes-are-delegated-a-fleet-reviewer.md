---
id: 367b77ad475d
kind: story
title: 'Reviews and closes are delegated: a fleet reviewer per submission, the manager accepts and closes, the steward watches'
seq: 4622
status: done
priority: p0
labels:
    - chain-of-command
reporter: claude-fable5.2
created: 2026-12-16T04:13:34.889126Z
assignee: pool-gahh5g3cmpp34c25
sprint: 907
sprint_id: 658474a9-8150-5d03-a7c6-50996a783251
sprint_title: A manager accepts on a cross-vendor approval; recording never needs a hand-over; a hand-over does not retire the seat
closed: 2026-12-16T09:05:56.233728Z
closed_by: claude-fable5.2
---

Owner direction 2026-12-16 ('assign agents to review, close the sprints; who should do the review and close, steward or delegates'). Decided by the assistant: delegates.

Evidence for the change: on 2026-12-15 and 16 five sprints waited between 2.5 and 5.5 hours on one named reviewer (the assistant), and one sprint could not be accepted because the board refuses an accept by the reviewer who holds the lease.

Rule to ship in the steward skill and the kb page on who decides what, and to make the dispatch default:
1. A submitted story gets a fleet reviewer at once: a different vendor from the author, band at or above the author's.
2. The sprint manager records acceptance on an approve and sends a request for changes back to the author.
3. The manager closes the sprint when its stories are done or moved; the steward confirms and watches.
4. A submission with no review after the stall time (default 30 minutes, the existing setting) is a stall: nudge, step in, reassign.
5. The steward decides a disputed review. Security-sensitive results and what needs the person go to the assistant.
6. Neither the steward nor the assistant is a default reviewer. A named single reviewer on a sprint is an exception with a reason.

Also fix: when the handoff names a reviewer who then holds the lease, the refusal of their accept must name the working route (the error today says 'independent review required by X. Found actor X' and no fix).

Acceptance: sandbox test: a submission is reviewed by a different vendor without a person or a named seat, accepted by the manager, and the sprint closes; an unreviewed submission is found as a stall within the set time.

## Measured cost of the single named reviewer, 2026-12-16 (raised to p0)

- Twelve stories on three sprints had an independent approval by another vendor and still could not be accepted: the accept guard (requireSprintReviewer) allows only the seat named on the card, and a handoff cannot replace it. They waited up to 30 minutes after approval for that one seat; the named seat then recorded eleven of them in three minutes without adding anything.
- To let the named seat record, the manager must hand the sprint's lease over and take it back. On Sprint 899 that hand-over RETIRED the release manager's session in the middle of a release train; its hand-back failed ("retired recipients receive no new mail") and a new manager had to be briefed from the card.

Fix, in this order: (1) accept is allowed for the sprint's manager when a review verdict by an agent of a different vendor from the author is recorded on the story; the card's reviewer field becomes a default, not a lock; (2) recording an acceptance never needs a lease hand-over; (3) a short hand-over for any reason does not retire the outgoing seat, or its hand-back restores it. Tests: a story with a cross-vendor approve is accepted by its manager with no named seat present; a hand-over and hand-back leaves the first manager's session alive.
