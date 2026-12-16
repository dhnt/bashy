---
id: 74c3aa3d3254
kind: feature
title: 'S902.8 The steward acts on stalls and enforces budgets: notify, step in, reap, review the sprint as new, reassign; extend by request or be terminated'
seq: 4546
status: ready
priority: p0
labels:
    - chain
    - supervise
reporter: owner
created: 2026-12-15T19:37:26.344179Z
assignee: claude-opus5.5
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
points: 5
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:14:20.000701Z
prepared_digest: sha256:32b4300f24b6b60efec31a00a17380b74e83edfee2a09f7f69a4f769c3ce9f42
---

Owner, 2026-12-16: 'It should also be part of the steward's responsibility to watch for stalled worker agents and sprint managers. Notify the sprint manager of the agents and steer; if not responding in a set interval, the steward steps in, reaps the workers and reassigns to a new sprint manager after reviewing (triage, prioritize) the sprint, treating it like a new sprint. The time, token and dollar budget must be enforced for the story and checked periodically. A sprint manager or work agent must request a budget extension or will be terminated. This way progress is monitored and made, and stalled processes are cleaned up.' And: 'get it right so we could smoothen out the workflow.'

This story was first filed as S895.1 (the steward watches the managers it dispatched); its first build was rejected three times and withdrawn on 2026-12-15, and it was wrongly closed as superseded on 2026-12-16 and reopened the same day. The review findings of that build are on this card's history and must be read first.

INVENTORY (inspected 2026-12-16)
- Built: the manager's ladder over its workers (nudge, step in, reassign, one rung per check; yoke pkg/weave/sprint_worker_stall.go, 'sprint monitor --act'); one resolver for the stall times (ask.StallThresholds; flag, environment, rules file, default 10 and 30 minutes); the steward FLAGS stalls on the card ('stalled, last progress ...') and does nothing more; a time box per sprint with 'sprint extend'; 'sprint abort' kills a sprint's runs and parks it; a pool lease is refused for an unattended caller without approvals; plan quota tracking (pkg/llmbudget); story times per agent from 'bashy otel query durations'.
- Missing: the steward acting on a stall; a budget per story; tokens and money per story ('bashy otel cost' returns nothing; fixed in story 5fb03ac38bfc); an extension request as a verb; the review of a reaped sprint as new.
- Evidence of the need: 87 stall flags on 2026-12-16, 5 followed by any action; leases free for up to 9 hours; three sprints stalled for 2.5 hours with only flags.

SPEC FIRST: the rule and one assertion per row go into the chain-of-command contract (story f5a8581a72fe) before code.

A. PROGRESS. A seat is progressing when it produced output in the window: a changed file in its workspace, a commit, a submission, a note or an answer. A lease heartbeat or checkpoint alone is 'alive, not producing'. Source: the fixed 'bashy agent' (story 5fb03ac38bfc); do not build a second measure.

B. THE LADDER, each rung journaled with the measured figures:
1. A worker stalls: the steward tells its sprint manager, naming the worker, the story and the last output. The manager steers or replaces it (its own ladder).
2. The manager has not acted within the interval: the steward steps in over it: looks at the worker (prompt waiting, quota, error, process gone), removes the cause or replaces the worker, and records that the manager did not act.
3. A sprint manager stalls: the steward nudges it directly.
4. No response within the interval: the steward REAPS the manager and its workers, in this order: mark the sprint 'being recovered' so nobody else takes it; never interrupt a merge, a push or a gate run in flight (a critical section is finished or cleanly aborted first); for every worker, push its branch or save its patch before stopping it; stop the processes; release the seats and claims.
5. Then the sprint is treated as NEW: the steward reviews it against what has landed since, records what was delivered, submitted or lost, triages and reprioritizes the remaining stories, cuts them to size, and re-prepares them so each is 'ready' again. Only then does it dispatch a new manager, from a different vendor than the reaped one.
6. Stop rule: a story reassigned twice is cut smaller or sent up with the reason, not handed out a third time. A sprint recovered twice goes to the assistant.

C. BUDGETS per story, and summed per sprint: time, tokens, and money where the use is metered (for a subscription plan the budget is tokens and share of the plan's quota; no invented price).
1. Set at preparation from measured figures for that kind of story and agent (the durations query: typical and slow), as settings with shipped defaults; recorded on the story.
2. Checked on the steward's schedule and by the manager for its workers.
3. At about 80 percent the holder is told.
4. An extension is asked for with one verb before the budget is reached: what is done, what remains, how much more. The manager grants within its sprint's budget; the steward beyond that; it reaches the assistant and the owner only when it would exceed a limit the owner set. Granted or refused, it is on the card.
5. At 100 percent with no request, or after a refusal: the holder is terminated by the reap steps above (save first), and the story returns to the queue with what was learned.
6. A request with no answer within the interval gets ONE short automatic extension and goes up a level; an agent is not killed because the level above was slow.

D. NOT DISTURBED: a seat that is producing and inside its budget is left alone however long it runs.

E. REPORT: the steward's hourly line gains stalls found, acted on, reaped, sprints recovered, extensions asked, granted and refused, terminated for budget.

LIMITS: reuse the manager's ladder, the stall resolver, the lease and claim records and the OTel stores; no new store. Everything is a setting with a shipped default. General for any outpost; nothing for our machines.

ACCEPTANCE, sandbox with stand-in seats, no person: a stalled worker is reported to its manager and replaced; a manager that does not act is stepped over; a stalled manager is reaped with every worker's branch saved first, the sprint is re-prepared and a manager of another vendor takes it; a reap waits for a merge in flight; a story over budget with no request is terminated and requeued; a request is granted within the sprint budget and refused beyond the owner's limit; a slow approver costs one automatic extension, not a kill; a producing seat inside budget is untouched for the whole test; the report line shows each count.

## FIRST ITERATION (MVP), owner 2026-12-16: this section overrides the scope above

Build only, as one steward duty on its existing schedule:
1. A stalled WORKER (no output for the stall time): the steward tells its sprint manager on the card and by message. If the manager has not acted within the interval, go to 3 for that sprint.
2. A stalled MANAGER: one nudge.
3. No response within the interval: REAP. Wait for a merge, push or gate run in flight; push each worker's branch or save its patch; stop the processes; release seats and claims; park the sprint in backlog with a card note of what was done, submitted and saved; tell the level above in one line.
4. TIME budget only, using what exists: the sprint's box. A sprint past its box with no 'sprint extend' on record is treated as stalled (2 then 3). No new verb.
5. The hourly line: stalls found, acted on, reaped.
Deferred to a second iteration: the automatic review of the sprint as new and re-dispatch (after a reap the steward or the assistant re-prepares it by hand), budgets in tokens and money, budgets per story, the automatic extension, the stop rules.
Tests: a stalled worker is reported; an unresponsive manager's sprint is reaped with branches saved and parked; a reap waits for a merge in flight; a sprint past its box with an extension on record is left alone; a producing seat is untouched.
