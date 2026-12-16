---
id: 367b77ad475d
kind: story
title: 'Reviews and closes are delegated: a fleet reviewer per submission, the manager accepts and closes, the steward watches'
seq: 4622
status: todo
priority: p1
labels:
    - chain-of-command
reporter: claude-fable5.2
created: 2026-12-16T04:13:34.889126Z
sprint: 895
sprint_id: 328bb79b-66e5-55e5-978a-a529fedbaa7e
sprint_title: 'Every level watches the work it assigned: nudge, step in, reassign'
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
