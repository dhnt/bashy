---
id: 566ad7154d78
kind: story
title: 'S902.7 Sprint hygiene and the water mark: close what is done, chase what waits, and at the mark re-evaluate, merge and drop'
seq: 4689
status: ready
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T17:08:39.833152Z
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:14:20.377357Z
prepared_digest: sha256:bd21a2e435970f86d8c8343dfe35287217fedaadae0684e9010f86c3889c0a1e
---

Owner, 2026-12-16: 'there are a lot of sprints created since the start of this session, but none or a few closed. The steward or some agent should be responsible for closing sprints that are submitted or done. Clean up. Occasionally consolidate or supersede sprints to move forward.'

Measured that day on the dev box: 32 sprints created in two days; before a hand cleanup 8 were closed. Four sprints had every story accepted and merged and still read 'doing' (906, 907, 908, 911); one integration sprint was finished and open (909); two overlapped others and were folded by hand (896 into 897, 895 into 902).

Inspected: the steward's duties are gauges, genie, health, resource-alarm, supervise, temp-prune, triage, upkeep, wakeup. None closes or tidies sprints. 'sprint end' and 'sprint move N done' exist; the upkeep plan lists a backlog pass (S15) that was never sprinted.

Just enough, one duty, on the steward's existing schedule:
1. Close: a sprint whose stories are all done and whose work is merged and pinned is ended by its manager; if no manager holds it, the steward ends it and records why. Under the closing rule this needs no person.
2. Chase: a sprint with submitted stories and no review after the stall time, or with no holder and open stories, gets a manager or is parked with the reason.
3. Propose: sprints that overlap (same plan document, same stories' files, one waiting on another) or have had no progress for a set time are listed with a proposal: merge into, supersede by, split, or drop. The steward applies a merge or supersede itself when both are its own outpost's and no story is in progress; otherwise it goes up one level. Every move is recorded on both cards.
4. Report: the hourly line gains open sprints, closed today, ready to close, idle.
Reuse the board's records and the existing verbs; no new store.

Acceptance: sandbox with stand-in sprints: a finished sprint is closed without a person; a sprint with an unreviewed submission is chased; two overlapping sprints produce one proposal and, when idle, are merged with both cards saying so; nothing with a story in progress is moved.

## The water mark (owner agreed, 2026-12-16)

The owner: "The water mark was what I have been doing since the beginning of bashy/dhnt. When the number of sprints and stories grew too big, I started to consolidate and close what was superseded, based on the priority and positioning of the features, to keep the stories manageable. This water mark would force a re-evaluation of the goals and features, and replanning, triage and prioritization, and remove some stories that could have become irrelevant."

So the duty does by rule what the owner has done by hand. The purpose is the re-evaluation, not the number: when the mark is reached, the goals and positioning are looked at again and the work is replanned to fit them.

Marks, as settings per outpost, team and organization, derived from measured capacity (stories closed per day, from the flow numbers), with these shipped defaults:

| Mark | Default |
|---|---|
| in progress | as many sprints as there are places to verify (flow setting F1) |
| ready queue | about 3 days of capacity |
| total open stories | high mark about 20 days of capacity; low mark about 10 |
| open sprints | about twice the number in progress |

At the high mark:
1. Intake narrows: a new story that is not a blocker names what it replaces, or goes to a holding list whose entries expire.
2. A wrap-up pass runs until the low mark is reached. It starts from the current goals and positioning (the focus use case, the owner's standing priorities, the open plans): what no longer serves them is the first to go. Then: merge duplicates, close what is superseded, re-scope or merge sprints, reprioritize, and mark non-essential stories won't-do with the reason 'water mark' and what it was weighed against.
3. Order of removal: agent-filed before person-filed; never touched before recently worked; seen once before seen repeatedly. Never removed by the pass, only proposed upward: blockers (something does not work at all), the focus use case, anything a person filed.
4. Reversible: a story closed by the pass keeps its reason and can be reopened; the person can restore anything.
5. Report: one line per pass: open against the marks, merged, closed, proposed for a decision; and the goals it was weighed against, so the re-evaluation is on record.

Measured when this was written: 729 open stories against about 25 closed that day, roughly a month of capacity; 32 sprints created in two days.

Acceptance addition: sandbox with stand-in stories above the high mark: the pass brings the count to the low mark; a blocker, a focus story and a person-filed story are untouched and listed as proposals; an ordinary bug made irrelevant by a landed feature is closed as superseded with the feature named; a closed story carries the reason and reopens; a new non-bug story above the mark is held unless it names what it replaces.

## Bugs are weighed, not automatically first (owner, 2026-12-16)

"Bugs do not always have the highest priority unless they are blockers, i.e. apps will not work. For some, key features could have priority too. And new features could automatically fix some of the bugs, and the bugs would not exist or become irrelevant."

So in the pass and in every prioritization:
- A blocker comes first: something that stops an app or a workflow from working at all.
- An ordinary bug is weighed with features against the goals. A key feature may rank above it.
- Before a bug is worked, and at every pass, ask whether a planned or landed feature removes it. If a landed one does, close the bug as superseded and name the feature. If a planned one will, link the bug to that feature and do not fix it separately.
- The intake rule above reads 'not a blocker', not 'not a bug'.

## A second trigger: growth with nothing delivered (owner, 2026-12-16)

"There is also another absolute mark: if no features are added but the number of stories and sprints is growing, something is off and a replan, triage and prioritization must be triggered."

This one does not wait for the high mark. It compares two measured numbers over a window (a setting; default one day, and also checked over a week):
- delivered: stories of kind feature or story accepted AND merged in the window;
- growth: open stories and open sprints at the end of the window minus the start.

Trigger when growth is positive and delivered is zero, or when growth outpaces delivered by a set ratio for two windows running. A count of closed bugs, test fixes, records or won't-do closures is not delivery for this purpose.

On the trigger the steward stops starting new sprints (work in progress continues), runs the same re-evaluation pass as at the high mark, and reports upward what it found as the cause: most often work that is started and not finished, stories being split, plans written in place of delivery, or agents filing findings faster than they are triaged. The report names the cause from the numbers, not a guess.

The case behind it: on 2026-12-15 and 16 on the dev box, sprints grew from 882 to 913 and open stories rose, while for a stretch of three hours no story was closed.

Acceptance addition: sandbox with stand-in stories: a window with new stories and no merged feature raises the trigger below the high mark; new sprint starts are held; a window with matching delivery does not trigger; the report states the measured cause.

## Out of a sprint is not out of the backlog (owner, 2026-12-16)

"A todo could be removed from sprints but could still stay in the backlog if of value, and could be added back to new sprints when the water mark becomes low, in the feedback loop (the intake and source of the backlog)."

So the pass has two different moves, and the marks count them apart:
- **Unsprint**: take a story off its sprint and keep it in the backlog with no sprint. This is the normal move for something of value that is not for now. It is not a closure and needs no reason beyond 'water mark'.
- **Close** (won't do, superseded, duplicate): only for what has become irrelevant or is covered elsewhere.

And the loop runs both ways. The backlog is a source of the feedback loop like any other intake: when the open work in sprints falls to the low mark, the steward draws from the backlog, best first by the goals, prepares those stories and forms the next small sprints from them. At the high mark it unsprints; at the low mark it refills.

The marks therefore apply to work in sprints (in progress and ready), which is what capacity limits. The backlog has its own, looser, mark, so that it is weighed and pruned from time to time and does not only grow.

Acceptance addition: an unsprinted story stays open in the backlog and is offered again at the low mark; a refill prepares stories before they enter a sprint; a closed story is not offered.

## FIRST ITERATION (MVP), owner 2026-12-16: this section overrides the scope above

Build only, as one steward duty:
1. CLOSE: a sprint whose stories are all done and merged is ended, by its manager or, with no manager, by the steward with the reason.
2. ONE mark and ONE trigger, read from 'bashy otel query marks': open stories in sprints above a setting (default 10 days of closed-per-day), or work opened with nothing delivered over the window.
3. On either: the steward starts no new sprint (work in progress continues) and posts ONE item to the level above with the numbers and a proposed list: sprints to merge or park, stories to unsprint. It moves nothing by itself in this iteration.
4. The hourly line: open sprints, closed today, ready to close, whether the mark or trigger is raised.
Deferred to a second iteration: the automatic pass (unsprint, close, merge), the holding list for intake, the refill from the backlog at the low mark, separate marks for the ready queue and the backlog.
Tests: a finished sprint is closed without a person; the mark raises the hold and the one item; delivery matching growth raises nothing.

## Sprints and stories per sprint are derived from capacity too (owner, 2026-12-16)

"In addition to the capacity water mark, the number of sprints and the number of stories per sprint should also be accounted for, computed based on the capacity."

One measured figure drives all the limits, so they agree with each other. Inputs, all measured: places to verify (lanes), seats that can run at once, the typical time of a story, the sprint box.

| Limit | Derived as | Typical result |
|---|---|---|
| sprints in progress | the smaller of lanes and seats divided by seats per sprint | a few |
| stories per sprint | what one sprint's seats finish inside its box: seats for the sprint x box time / typical story time, capped so a manager can still review them | about five |
| open sprints (in progress and ready) | about twice the sprints in progress | |
| open stories in sprints | open sprints x stories per sprint; this is the capacity mark seen another way | about ten days of closed-per-day |

Each is a setting whose default is computed, shown with the figures it was computed from ('bashy otel query marks'), and can be overridden per outpost, team or organization. A sprint above its story limit is cut at preparation; a new sprint above the sprint limit waits or replaces one.

First iteration (Sprint 914, W3) uses the last row only. The other three rows are second iteration.
