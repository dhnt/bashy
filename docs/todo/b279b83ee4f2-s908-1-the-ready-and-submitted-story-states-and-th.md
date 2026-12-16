---
id: b279b83ee4f2
kind: story
title: S908.1 The ready and submitted story states and the gate at dispatch
seq: 4655
status: done
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T06:57:33.554696Z
assignee: pool-h4bq4oug2wyg4vka
sprint: 908
sprint_id: 25ea1c7f-c176-54e4-9e28-c1a0aaa35567
sprint_title: Two story states, ready and submitted, and the gate that dispatches only ready stories
closed: 2026-12-16T09:06:07.782789Z
closed_by: claude-fable5.2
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

## A state for it: `ready` (owner question, 2026-12-16)

"Should we enforce that sprint stories must be reviewed and updated, with a state (e.g. reviewed)?" Yes.

Inspected: a story's states today are todo, assigned, doing, blocked, done, wontfix (`yoke/pkg/todo/todo.go`). Nothing distinguishes a story someone has read and prepared from one that was only filed. On 2026-12-16 the store held 729 stories in todo.

Design, just enough:
- One new state, `ready`, between todo and assigned. It means: reviewed against what exists, triaged, prioritized, sized and briefed, with the story text updated to say what remains. The word `reviewed` is avoided because review already means the check after a story is submitted.
- Only the prepare step sets it, and it records who prepared, when, and a digest of the story text and the inventory result.
- Dispatch (assign, handoff, a worker's claim) takes only `ready` stories; todo is refused with the command to prepare. This is the gate of the section above, expressed as a state the board can show and count.
- It goes stale by itself: if the story text is edited afterwards, or it has waited longer than a set time (default 14 days), it returns to todo with the reason "needs another look".
- Triage outcomes that are not `ready` use the states that exist: done, wontfix (with "duplicate of" or "superseded by"), blocked.
- The board and the steward's report show the count of todo against ready, so an unprepared backlog is visible.

Existing stories are not migrated in bulk: they stay todo and become ready as they are prepared; the backlog pass of auto evolve works through them. Adding a state touches every verb that switches on status, so this part is planned and reviewed as its own change inside this story, with the list of touched verbs written first.

Acceptance addition: a prepared story shows `ready` with who and when; an edited ready story returns to todo; dispatch of a todo story is refused; counts appear on the board.

## A second state: `submitted` (owner, 2026-12-16)

"Add another state to distinguish done by agents and closed by the sprint manager: two stages, so sprint managers know the agents have completed the story and it is waiting for review and close." Agreed.

Inspected: `sprint submit` exists and writes an event on the card; a weave run has a state "submitted" (`yoke/pkg/weave/weave_story_tick.go:493`); but the story in the store stays `doing` or `assigned` until it is accepted. On 2026-12-16 a story submitted an hour earlier still read `status: doing`, and seventeen such stories could only be found by reading event lines.

Design, just enough, using the word the verb already uses:
- `submitted`: set by `sprint submit` when the worker hands in its evidence; records who and when.
- `sprint accept` moves it to `done`, recording who closed it; `sprint reject` moves it back to `doing` with the findings.
- The board gets a column and a count for it, with the age of the oldest; that is the "oldest unreviewed submission" number read straight from state, and the limit on stories waiting for review counts this state.
- `done` then always means accepted by the manager; "finished by the agent" is never shown as done.

Full lifecycle after both changes: todo, ready, assigned or doing, submitted, done; with blocked, known and wontfix as today. Both states go in as one planned change, since they touch the same verbs.

Acceptance addition: a submitted story shows `submitted` with who and when; accept makes it done, reject returns it to doing; the board counts submitted stories and shows the oldest one's age.
