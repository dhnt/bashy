---
id: e584c587478a
kind: story
title: 'S903.5 The conductor''s loop is built in: one driver takes a sprint from backlog to done; the steward runs it over its queue'
seq: 4649
status: todo
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T05:49:28.424525Z
sprint: 903
sprint_id: f5b85607-bf42-51fc-80c7-bac003de21de
sprint_title: 'Four retro findings built: accept is the merge, does-bashy-do-this, status names its evidence, error fixes are tested'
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
