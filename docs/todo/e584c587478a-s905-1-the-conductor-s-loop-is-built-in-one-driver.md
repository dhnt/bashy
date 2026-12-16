---
id: e584c587478a
kind: story
title: 'S905.1 The conductor''s loop is built in: one driver takes a sprint from backlog to done; the steward runs it over its queue'
seq: 4649
status: done
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T05:49:28.424525Z
assignee: pool-yhxra5jjbjo3zb4k
sprint: 905
sprint_id: b84ddcc6-c510-56db-99f3-da93162af753
sprint_title: 'The conductor''s loop built in: one driver takes a sprint from backlog to done'
closed: 2026-12-16T09:06:38.132548Z
closed_by: claude-fable5.2
---

Owner, 2026-12-16: 'steward is not steering/managing well as expected ... expected to proactively manage like what we did yesterday - super efficient/productive'.

Measured contrast on one outpost:
- 2026-12-15, one conductor working directly: sprints of one to five stories, each handed to one worker with a complete brief, checked after five minutes, reviewed the moment it was submitted, merged and pinned at once, then the next. Sprints closed in minutes to under 30 minutes.
- 2026-12-16, a steward over managers: ten sprints open at once; managers asked the steward's go for single steps (a probe, a rerun, a reviewer choice); leases sat free for up to 80 minutes; stalls were flagged and not reassigned; in three hours no story closed.

What the conductor did that the steward's instructions do not make it do:
1. Few things at once, finished before the next starts.
2. The brief carries the decisions for the foreseeable outcomes, so the worker does not come back to ask.
3. Review starts when the story is submitted, by whoever is ready, and the merge follows the approval in the same pass.
4. Technical steps are decided where the work is; only exceptions go up.
5. It watched closed stories, not live seats.

Wanted, general for every outpost's steward: this loop written as the default operating loop in the steward skill, in place of step-by-step authorization; 'stories closed per hour' and 'oldest unreviewed submission' as the first lines of steward status and of its report to the assistant; a steward whose number stays at zero past the stall time is itself a stall for the level above. Settings F1 to F6 of docs/plan-flow-settings.md are its limits.

Acceptance: sandbox with stand-in agents: five small sprints go through a stand-in steward with no question raised to the level above and each story reviewed and merged within the set times; the status shows the two numbers; a steward that closes nothing is reported as stalled.

## Built in, not only written down (owner, 2026-12-16)

"We should have something of yesterday's workflow built into the support for steward/sprint managers."

So the loop is a thing bashy runs, with the agent supervising, where today it is a recipe an agent must remember. The verbs exist one by one (add, assign, await, review, accept, merge, the pin sync, end) and a manager strings them together by hand with a decision between each; that hand-stringing is where the day's waiting happened.

Build: one driver for a sprint, as a Bash# skill-script over the existing verbs (name is the implementer's choice). Given a sprint it does, per story in priority order, with no question between steps:
1. start one worker in its own workspace and branch with the brief from a template: goal, acceptance, what exists, what not to touch, and the decisions for the foreseeable outcomes;
2. check at five minutes that the story is claimed and a file has changed; walk the stall ladder if not;
3. on submit: run the tests of what the story touched on a machine that allows it, and start a review by the first ready vendor other than the author's, with a time limit;
4. on approve: merge the branch (accept is the merge, S903.1), bump the consumer pin where the story names one, push; on request for changes: send it back once with the findings, then again by a different worker;
5. next story; when all are done, run the sprint's automated acceptance once and end the sprint.
It stops and reports upward only on: the stall ladder exhausted, a budget or security concern, a go the chain reserves, a failed acceptance it cannot attribute to a story. It is resumable after an interruption and prints stories closed per hour.

The steward runs the same driver over its queue of sprints within the flow settings (F1 to F6). A manager or steward agent supervises the driver and handles what it reports; it does not hand-run the steps.

Acceptance: sandbox with stand-in agents: a sprint of three small stories goes from backlog to done through the driver with no agent decision between steps and each story merged once; a stalled worker is replaced; a rejected story is reworked and merged; an interrupted run resumes without repeating a merged story; the two numbers are printed.

## Prior art (2026-12-16)

Read docs/research-agent-workflow-prior-art-2026-12.md before building. Taken into this story: a limit on stories waiting for review that stops new dispatch until it drains; review findings go back to the session that wrote the code, resumed, before a different worker is tried; review latency reported as its own number. Read opentree (Go, MIT to verify) before writing the worktree and review-return code; record the licence check if any code is taken.

## Three duties the loop must make the steward and manager do (owner diagnosis, 2026-12-16)

"The steward is not preparing the sprints (read them, triage and prioritize, hand off with instructions), not reviewing promptly after stories are completed, and not actively engaged with the sprint managers and agents."

Evidence from the day: handoff briefs were lists of prohibitions with the same boilerplate appended to each, not the decisions the work needed; sprints of 14 to 20 stories were dispatched uncut; seventeen submissions waited for review; the journal records observing and authorizing, rarely unblocking.

So the driver has a step before and a duty during, and neither is optional:

0. PREPARE, before any dispatch. Read the sprint and its stories; check what already exists; cut stories to size and order them by priority and dependency; write for each the brief: goal, acceptance, where to look, what not to touch, and the decision for each foreseeable outcome. The driver refuses to dispatch a sprint with no prepared brief, an oversized story, or acceptance that needs a person, and names the fix. Preparation is itself recorded on the card, so the level above can read it.

R. REVIEW on submit (step 3 above), measured: review starts within the set time or it is a stall.

E. ENGAGE while work runs. A question or blocker from a worker or manager is answered within the set time (default 10 minutes) by the level it was sent to, with a decision, not an acknowledgement; the status shows the oldest unanswered question beside the oldest unreviewed submission; a level whose answers are late is itself a stall for the level above. Checking in means reading what the worker wrote and removing what blocks it.

Added to the acceptance: an unprepared sprint is refused with the fix; a prepared one is dispatched with its briefs on the card; a stand-in worker's question is answered with a decision within the set time, and an unanswered one is reported as a stall.

## Prepare means review, triage and prioritize first (owner, 2026-12-16)

"This is why it is critical for any managing agents: review sprint stories, triage, prioritize first."

The case behind it: the assistant filed a p0 feature and stated that pooled resources were missing; an inventory an hour later showed the capability was built and three small gaps remained. A manager that dispatches such a story has agents build what exists.

So the PREPARE step, for every story before any dispatch, at every managing level (assistant, steward, manager):
1. Review: read the story and what it rests on; take the inventory of what already exists for it (code, design records, finished sprints) and write it on the card. A story whose claim "this is missing" has no search behind it is sent back to its author, not dispatched.
2. Triage: done already, duplicate of another story, superseded, or real. Close, merge or keep, with the reason.
3. Prioritize: bugs and blockers, then the focus use case, then the rest; dependencies before dependants.
4. Then cut to size and write the briefs.
The driver records each of the four on the card and refuses a dispatch without them. The level above reads the record, and a managing agent's own stories get the same treatment as anyone's.
