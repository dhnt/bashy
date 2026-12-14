---
id: 0230db638047
kind: feature
title: 'Plan-work-review loop: handoff to a seat, wake the reviewer on done, no self-accept, workflow starter (A/O/C)'
seq: 4389
status: done
priority: p1
labels:
    - sprint
    - workflow
created: 2026-12-14T15:16:06.979536Z
closed: 2026-12-14T15:27:33.638002Z
---

Owner request 2026-12-14: bashy supports the loop used all day today in a
group or circle: agent A reviews and trims the plan and estimates, agent B
does the work, agent A reviews the result and files follow-ups; the owner
answers only go/no-go. A/O/C personas: O decides, the reviewer seat plans and
reviews, the worker seat conducts. One tool may hold both agent seats.

Today each step was glue done by hand. Smallest delivery, reusing what
exists (sprint assign/review/review-result, submit/accept, team templates,
workflow starters):

1. Handoff to a named seat, recorded and confirmed. Today the reviewer found
   the session with `chat sessions` and sent the brief with `chat steer`; the
   line sat unsent in codex's input box until the owner pressed Enter. A
   handoff (sprint or todo to a seat or live session) is recorded on the card
   and reports whether the session started a turn; if not, it says so with
   the fix (`bashy chat steer ID --enter`).
2. The reviewer is woken when the work is done. The owner had to say "it is
   done" each time. A story submit and a sprint end notify the reviewer seat
   (bus/mb), with no polling.
3. No self-acceptance when a reviewer seat exists. In Sprints 862/864/865 the
   codex conductor accepted its own stories within seconds. With a reviewer
   seat on the card, accept (or sprint end) routes to that seat; the review is
   minutes, scaled to risk (no hour-long review).
4. A workflow starter `plan-work-review` beside auto-issue-resolution and
   build-release-install (data): seats O, reviewer, worker; steps plan review,
   handoff, work, result review, follow-up todo; escalation to O only for
   go/no-go. Works in one owner's group or across a circle.

Tests with fake seats, no real accounts: handoff recorded and an unstarted
turn reported; submit and end wake the reviewer; accept by the worker is
refused with the fix when a reviewer seat exists; the starter runs end to end
with one tool in both seats.

Delivered in yoke 70222add and bashy a6593c75, pinned by bf94b16d28.
Use `bashy sprint handoff N --to WORKER --reviewer REVIEWER -m BRIEF`
with optional `--todo STORY`. The worker hands the lease back after submit.
A new structured turn start confirms delivery. For an unconfirmed turn,
check the input box before using the suggested Enter command.

Fake-seat Go tests passed in weave, chat, bus and examples/workflow.
Removing the reviewer checks or wake path reproduced the expected failures.
The installed workflow passed its contract check. The separate sprint
adapter TestStandaloneHelpAndDeps failed on both 8c66ba3c and a6593c75
because pkg/chat/fix_session.go imports coreutils/cmds/tty (55464aeb).
