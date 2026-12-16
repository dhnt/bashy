---
id: b279b83ee4f2
kind: story
title: S905.2 The driver's prepare record and its engage and review-limit numbers
seq: 4655
status: todo
priority: p1
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T06:57:33.554696Z
sprint: 905
sprint_id: b84ddcc6-c510-56db-99f3-da93162af753
sprint_title: 'The conductor''s loop built in: one driver takes a sprint from backlog to done'
---

Cut out of S905.1 (e584c587478a) on 2026-12-16 because that story grew past one worker's 30 minutes as sections were added to it. This story carries, from that card: the PREPARE record per story (inventory of what exists, triage, priority, cut, brief) and the refusal to dispatch without it; the ENGAGE duty (a question answered with a decision within the set time; the oldest unanswered question in the status); the limit on stories waiting for review that stops new dispatch; review findings returned to the authoring session before a different worker. S905.1 keeps the core loop only: start a worker with the brief it is given, five-minute check and replace, test and review on submit, merge and pin on approval, next, close, resumable, stories closed per hour.

## Enforced by the tool, so an agent cannot skip it (owner, 2026-12-16)

"There should be some dhnt/bashy defined and enforced mechanism in place so no agent could fail."

Inspected first: bashy already enforces rules at the verb, fail-closed, and this story extends that, adding no second mechanism.

| Existing gate | Where |
|---|---|
| a sprint cannot be taken or started without a primary goal and a plan | `yoke/pkg/weave/weave_story_orientation.go` |
| a seat's band is checked at take and handoff | `yoke/pkg/weave/sprint_band_gate.go` |
| priority-first execution; a lower-priority focus needs a recorded override | the sprint card's execution line |
| a commit without sprint and story trailers is refused; private text is refused | the commit-msg hook, `script/scrub-gate.sh` |
| an unattended lease without approvals is refused | `yoke/pkg/agentpool/lease.go` (Sprint 895) |

Add to the orientation gate, checked at take, start, handoff and assign:
1. Every story to be dispatched has a prepare record: inventory, triage result, priority, size, brief. Missing: refused, naming the story and the command that writes the record.
2. The tool does the checking it can do itself, so compliance does not depend on the agent remembering: the inventory lookup (S903.2) runs when a feature story is created and when it is prepared, and its result is attached; the size is estimated from the story text and the files it names; a claim "missing" with an empty lookup is marked as such.
3. Bypass is possible only as a recorded override with a reason, shown on the card and counted in the steward's and assistant's report, as the priority-first override is today.
4. The same gate applies whoever dispatches: a worker's manager, a steward, the assistant.

Principle to add to the shipped rules once this lands: a rule that matters is a gate at the verb, with the fix in its refusal and a recorded override; guidance explains the gate and is never the only enforcement.

Acceptance addition: a handoff of an unprepared story is refused by the gate with the command to prepare it; with the record it proceeds; an override is recorded and reported; the lookup result is attached without the agent asking.
