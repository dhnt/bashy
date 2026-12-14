---
id: cfe6e0cee439
kind: task
title: 'Supervisor follows the plan-work-review model: plans, trims, hands off, reviews, accepts and ends; coordination steers are not outside help'
seq: 4431
status: done
priority: p1
labels:
    - sprint
    - supervisor
created: 2026-12-14T18:21:15.188321Z
closed: 2026-12-14T18:50:28.936286Z
---

Owner decision 2026-12-14: the plan-work-review model
(docs/model-plan-work-review-session.md) becomes the model for the supervisor
of sprint managers. Today's skill doc contradicts it: the supervisor may only
watch, tick, instruct, ping and abort; the manager accepts its own stories;
every supervisor instruction counts as outside help against the manager.

Change (docs and two small rules; no new mechanism):
1. skills/bashy/commands/supervisor.md: the supervisor reviews and trims the
   plan at source, estimates from measured data, hands off with `bashy sprint
   handoff N --to MANAGER --reviewer SUPERVISOR`, steers on coordination,
   reviews in proportion to risk, accepts each story, ends the sprint, runs the
   cleanup checklist, files one follow-up todo and reports once. The owner
   decides only (go/no-go, waivers, policy, credentials).
2. skills/bashy/commands/conductor.md: the manager takes the sprint, conducts
   it (with its fleet), submits and hands the lease back to the reviewer seat;
   it never accepts or ends its own sprint when a reviewer seat is set (the
   refusal exists since todo 0230db63).
3. Scoring: a coordination steer (claim release, submitting an unsent line,
   venue fix) is recorded but not counted as outside help; an instruction about
   the work still counts. Keep the manager scored on delivery against the
   estimate and on what review found. The bypass deduction comes from todo
   ebb4a18f; do not duplicate it.
4. Test: the supervisor seat can accept and end only when it is the sprint's
   reviewer seat; a coordination steer leaves the outside-help count unchanged.
Regenerate any embedded copy the skill docs feed (bashy skill show supervisor
must print the new text). Point both docs to the model doc.
