---
id: 79b45832b0bf
kind: feature
title: S933.3 the supervisor of a sprint is the manager's direct superior in the chain for that sprint
seq: 4880
status: todo
priority: p2
reporter: qiangli
created: 2026-12-19T08:14:19.786083Z
sprint: 935
sprint_id: 4d259b38-a49d-5c55-aaad-518cd9b56eda
sprint_title: Supervision credit and chain, and GLM-5.4 for zcode
points: 2
parent: 98feb7a7a2bb
---

Owner, 2026-12-19: the sprint manager should consult the managing agent through the chain of command, and the supervisor should stand immediately above the manager, so the manager is its direct report. The owner left it to the supervisor's judgement whether this helps more than it burdens; it is kept small for that reason.

What exists, read at yoke head (`pkg/team/chain.go`, `pkg/steward/cli_deputy.go`): the chain is owner, assistant, steward, sprint conductor, worker. A conductor's parent is the steward, or a steward's deputy whose scope covers the sprint. Only the steward can grant a deputy (`bashy steward deputy add SEAT --sprints N`). A sprint's named reviewer is not in the chain at all. On Sprints 931 and 932 the managers could reach the supervisor only by writing on the thread.

Prior art: this is the existing deputy rule applied to the seat the sprint already names; nothing is taken from outside. Pitfall to keep out: a seat that names itself reviewer must not gain a decision it could not make before.

Wanted: while a sprint has a named reviewer or supervisor that is not its manager, `bashy team chain` for that sprint's conductor shows that seat as the link directly above it, and a manager's `bashy approve request` reaches it first. The link exists only for that sprint and ends when the sprint ends. It answers what a deputy scoped to the sprint may answer; a person-only decision still goes up unchanged.

Contract first, one assertion per case: reviewer named, the conductor reports to it; no reviewer, the steward as today; a covering deputy and a reviewer both present (state which wins and why); the reviewer is the manager (no link); sprint ended (link gone); a person-only request passes through.

First to return to backlog if the budget runs short. If the smallest change is larger than about 100 lines, stop and say so on the thread: it then needs its own plan.

Judge: independent review by the supervisor (who may answer for whom).
