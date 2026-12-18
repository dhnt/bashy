---
id: 7db3a0a4d687
kind: feature
title: 'S929.4 bounded sprint: supervise sets and locks spec, budget, judge and test level; over budget closes the sprint in a good state'
seq: 4811
status: todo
priority: p1
labels:
    - workflow
created: 2026-12-18T20:48:57.441057Z
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: the intake rod, graded intake and bounded sprints (MVP)'
---

Owner rule (2026-12-18): the auto evolve workflow always runs a bounded sprint. Last week sprints and stories grew with nothing closed (todo store, 12-11 to 12-17: 756 opened, 325 closed), and the effort was stopped. A sprint is bounded when it has its own done-check (a strict spec written before handoff by someone other than the doer) and a fixed budget.
What exists: 'sprint supervise' (reviewed plan, brief, estimate, trims, lease a manager, wait for its return, close-out), 'sprint budget' (range), 'sprint estimate', 'sprint start' (cutoff), 'sprint stop' (planned against actual), 'sprint extend', 'sprint supersede', 'sprint panel', the require:review and require:prepared directives. What is missing is enforcement: the time-box is advisory (a 2-hour box stood 69 hours overdue on 2026-12-18) and the sprint manager can move its own cutoff.
Change (just enough):
(1) Handoff gate. 'sprint supervise' refuses to lease a manager unless the card carries five fields set by the supervisor (the steward or whoever manages the sprint manager): spec with acceptance, budget as a range (expected and hard stop, in time and tokens; dollars derived), judge (who reviews, never the doer), test level (unit, limited integration or end-to-end), and the reviewed story list in priority order with the master execution plan updated. The refusal names the missing field and the command that sets it.
(1a) The review, three steps (owner, 2026-12-18). Before handoff the supervisor, for every story: (i) inspects the code and never assumes: what already exists is found at the source, so nothing is repeated or reinvented, and the story is written as what remains; (ii) cuts to KISS/MVP: each story is split as needed so the sprint implements only the minimum working feature, and every advanced feature is filed as a backlog todo, built only later, with others, after it passes another review; (iii) follows best practice and common convention, and where something is uncertain researches the state of the art, online if needed, and cites what it used. The gate checks the review record, not the judgment: per story, what was inspected (paths or verbs found), the trims (supervise --trims, "none" allowed) with each split-off todo named, and the sources for any uncertain point ("none uncertain" allowed).
(2) Lock. After handoff the five fields are read-only to the sprint manager; 'sprint edit' and 'sprint extend' on them are refused for the manager with the command that asks the supervisor. No story is added to a running sprint; extras are filed to backlog.
(3) Test level default, as data the supervisor may override: a surface with a CONTRACT.md runs its own judge; a change crossing modules or the wire gets limited integration; anything else unit tests; end-to-end only when the acceptance is a journey.
(4) Over budget. At the hard stop the driver dispatches nothing more, checks the state is good (the code builds and the tests that were green before the sprint are still green), accepts what is done, closes the sprint and wakes the supervisor. A build or test failure found by that check is filed as a todo, not fixed in the closing sprint. Unfinished stories and those todos return to backlog.
(5) What follows. The supervisor reviews the delivery against the locked spec and planned against actual, then plans a new sprint with new stories from the current goal; the unfinished stories and the filed failures are candidates for it, not carried over as they are. The new sprint passes the same gate.
Acceptance (sandbox, stand-in agents, no person): supervise refuses a card missing any one of the five fields or any of the three review entries and passes with all of them; the stand-in manager's attempt to extend, to edit a locked field or to add a story is refused with the fix named; a sprint driven past its hard stop is closed with done stories accepted, one planted failing test filed as a todo, unfinished stories back in backlog and the supervisor woken; no successor sprint exists until the supervisor creates one through the gate. Existing sprints with no fields set keep working as today until supervised.
Not in this item: the open-work water mark (S902.7, 566ad715), the per-fix size gate (S851.9, 413d3d0b), dollar pricing or bids, re-planning existing sprints, any view.
Prior art: inside bashy, the verbs above and docs/workflow-chain-of-command.md (steps 1, 2 and the not-yet-enforced list). Outside, the time-box with a fixed scope and a separate acceptor is common practice (Scrum sprint cancellation returns unfinished items to the backlog for re-estimation; fixed-price contracting sets acceptance before work starts); recorded from memory, not a fresh search. Pitfall: the doer choosing its own judge or bar, and an editable budget; both are closed by the lock. Taken: time-box, locked acceptance, re-plan at the stop. Not taken: an automatic successor sprint.
Design: docs/workflow-chain-of-command.md
