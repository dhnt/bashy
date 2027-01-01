# The workflow: chain of command and how work flows

This workflow applies to every Bashy user, from one person on one device
to teams working across multiple outposts and AI providers.

What makes it followed is the last column of each table: a gate, a
contract or a duty in bashy, not this text. Where that is not built yet,
the page says so.

## The chain

    owner  <-  personal assistant  <-  steward (one per outpost)  <-  sprint manager  <-  worker

| Property | Enforced by |
|---|---|
| The assistant is a seat of the owner, held by whichever of the owner's sessions is active, on any tool, device or surface | the identity rule (a session started by the person is the person); contract in progress (Sprint 913) |
| One seat, many channels at once | contract in progress |
| The seat directs and decides technical questions; it cannot give a person-only approval | the approval chain refuses it today, even on instruction |
| The seat is not in the delivery path | acceptance is by the sprint's own manager; a review by another vendor is required only where the sprint turns it on (`require:review` directive, or a named reviewer) |
| One root per outpost: its steward; all stewards report to the one seat | `bashy team` chain; contract in progress |
| Every chain on an outpost ends at its steward: delivery, standing duties, release, rooms, deputies, requests from other owners | contract in progress |
| Chains of different owners never merge; they meet as requests | the hub is a relay only; the gateway refuses a command on a host the caller does not own |
| With nobody present, escalations wait in Needs-you and stewards continue | built; delivery of reports to the next session is in the contract story |

## Keeping the personal assistant and steward available

These duties follow the **role** across users, devices, providers and
session names. No team setup is required.

Keep each user's authority separate. A shared device, team membership or
message from another user gives no right to act on someone else's behalf.
Personal orders are stored per Bashy home. Do not rely on a shared Bashy
home to isolate different users.
When a role changes hands, pass on open requests and pending decisions.
Personal execution orders expire on transfer.

Both seats answer the person first and check new
instructions before resuming work. They research questions, make decisions
within their authority, document findings, file and prioritize stories and
sprints, delegate, check evidence and report outcomes. Send a short update
when a result will take time. Keep the conversation available while work runs.

Use the roles available in the user's team. Send work down the chain above
and return results and blockers up it. If only one coordinating role is
present, it can delegate directly to a qualified new agent. If neither
is present, the user can work directly or choose an agent.
Start at the seat that received the request. A sprint manager assigns
implementation, tests and independent technical review, then accepts and
closes on evidence. Neither senior seat should become the default manager,
worker, technical reviewer or release operator.

Either seat may appoint a **new agent outside the standing chain** for a
bounded assignment, for example an independent check or a task without a
manager. Record the scope, agent, reporting route, next check and expected
evidence. Confirm receipt. The assigning seat follows through to completion.
Coordinate with the manager of any affected sprint. Do not take over its
workers, duplicate an assignment or grant extra authority. If nobody can
take the work, report the blocker and find a replacement.

Only an explicit request from the person for that seat to do a specific
task itself permits hands-on delivery. “Fix this” calls for delegation.
“Steward, write this patch yourself” covers that patch alone. Record the
request and scope. The exception ends on completion, cancellation or transfer.
Urgency, convenience and another agent's request do not grant it. Required
independent review and person-only approvals still apply.

### Authorizing one personal sprint action

Answers, research, filing and ordinary delegation require no extra owner
action. Outside sprint commands, record the person's explicit direction
and its scope in the conversation.

The owner can issue an order from their own terminal.
Check `bashy sprint personal --help` for availability. Replace
`SPRINT_NUMBER` and `FULL_STORY_ID` with the intended sprint and story.

```sh
bashy sprint personal SPRINT_NUMBER FULL_STORY_ID --role assistant --action claim --scope "prepare the report personally"
```

If an agent runs the command, the owner must answer the separate approval
question personally, even after asking in chat. Choose `assistant` or
`steward` and one action from `claim`, `assign`, `dispatch`, `review`
or `manage`. For a sprint manager or reviewer appointment, use `-` in
place of the story ID. For review of a specific submission, use the full
story ID with `--action review`.

The order authorizes one operation. Perform it separately within 15 minutes.
Once consumed, the order stays spent even if the subsequent launch fails.
Completion, transfer or changes to the task invalidate the order. Only the
owner can authorize cancellation, using the same approval route. To withdraw
an unused order, repeat the same sprint, story, role and action with
`--cancel` in place of `--scope` and its value. A new operation requires a
new order. Access, independent review and release decisions remain separate.

## Who is who

| Started by | Is | Enforced by |
|---|---|---|
| the person | the person, with the tool as a channel note | built (Sprint 912); contract in progress (Sprint 913) |
| the dispatcher | a named roster member with a stable id | built (Sprint 912) |
| the outpost's service manager | the outpost | built (Sprint 912, after a regression) |
| none of these | unattributed, refused with the fix | built |

## Managing the team on an outpost: two sets of verbs

Owner, 2026-12-16: an outpost's organization is managed with CRUD for
agents and CRUD for chains. Both exist; nothing else is needed to build a
team.

| What | Verbs | Notes |
|---|---|---|
| Members: who is on the team, on which tool and model | `bashy agent add NAME --tool T --model M`, `agent set`, `agent edit`, `agent show`, `agent list`, `agent roster`, `agent retire`, `agent unretire`, `agent rm`, `agent clone`, `agent verify` | a member keeps its id through a rename, a retire and a change of model; several members may share a tool and model |
| Chains: who reports to whom | `bashy team add ROLE --reports-to PARENT`, `team set`, `team assign ROLE --to MEMBER`, `team vacate`, `team rm`, `team show`, `team chain`, and whole chains with `team templates`, `team apply`, `team save` | every chain must reach the steward; depth at most six; a role has its own inbox |

A member is put in a chain with `team assign`. The person and the steward
may change anything; an agent only at or below a role it holds.

Open on 2026-12-16: from a person's own session in a vendor tool the team
verbs are refused since the identity change (story `f5a8581a72fe`), and
the roster shows a member's record role, not the role it holds in a chain.

## How a piece of work flows

| Step | Rule | Enforced by |
|---|---|---|
| 1 Prepare | read the story, check what exists inside bashy and outside, triage, prioritize (blockers first; bugs weighed with features), cut to about half an hour of agent work, write the brief with its decisions | the `ready` state records a prepared story; the gate at dispatch is off unless the sprint turns it on (`require:prepared` directive); the tool doing the lookup itself is not built |
| 2 Spec first | a change to a surface with a contract changes the contract and its assertions first | rule in the project instructions; a check at dispatch is not built |
| 3 Dispatch | one worker for a small sprint; only when there is a place to verify; never unattended without approvals | unattended refusal built (Sprint 895); the limit by free lanes is not built (Sprint 914) |
| 4 Watch | claim within five minutes or replace; whoever assigned it watches it: nudge, step in, reassign | the manager's ladder is built; real progress in `bashy agent` is not (Sprint 914) |
| 5 Verify | the story's own automated tests; the full gate once per sprint | by brief today; routing by what a machine may run is not built |
| 6 Review | short: spec, design, security, tests present and passing; another vendor; about ten minutes; one round | opt-in per sprint: `bashy sprint directive add N TEXT --by operator --preapprove require:review` enforces a reviewer of another vendor, `bashy sprint directive rm N ID` stops it; the time and round limits are not enforced |
| 7 Accept | by the sprint's manager, on the story's evidence and on the review where one is required; the story shows `submitted` until then | built (Sprints 907, 908) |
| 8 Merge | accepting is merging; unreviewed work never sits on a shared main line | not built (Sprint 903, in review); today the manager must push and pin after accepting |
| 9 Close | a sprint closes when its stories are done; checks that need a person are rows in the one UAT sprint, after deploy | by rule; the steward's hygiene duty is not built (Sprint 914) |
| Start clean, end clean | see "A sprint starts clean and ends clean" below: the manager cleans up, the supervisor checks | close looks only at the repositories and runs linked on the card (`bashy sprint prune`); start checks nothing; the supervisor's check is by rule (todo `e4d4bc4ddf8e`) |
| 10 Fix forward | a defect is fixed on top; taken back only for harm that cannot be undone or a system its owner marked critical | by rule; the delivery policy record is not built |

One driver runs steps 3 to 9 for a sprint (`bashy sprint drive`, Sprint
905, core accepted, being adapted to steps 1, 6 and 7).

## A sprint starts clean and ends clean

Owner rule (2026-12-26). Cleaning up is part of the sprint, not work for
whoever comes last. The **manager** does it; the **supervisor** checks it
before accepting the close.

What the sprint made is released: weave workspaces and extra clones,
branches (local and pushed, in every repository it touched), temp folders,
folders, images and processes on the test hosts, claims and seats, and the
agent sessions started for it.

- **At the start** the manager looks at the same list. Leftovers of an
  earlier sprint go back to that sprint's supervisor, or are taken over as a
  named story. Work does not start on top of them.
- **During the sprint** a story's workspace and branch go when the story is
  accepted, not at the end.
- **At the close** every branch is merged, dropped with a reason, or handed
  to a named story; records are committed and pushed. A branch is deleted only
  when it is an ancestor of the main branch or `git cherry` shows nothing
  unique. Anything kept has an owner, a reason and an end date on the card.
- **The supervisor** runs the check itself, does not take the manager's word,
  and sends the close back when something is left without an owner.
- **When paused** the manager leaves handoff notes a new manager can resume
  from without asking: what is done with its proof, what is in progress and
  where, the next step as a command, what blocks it, which checks ran, and
  what is kept and why (`bashy sprint pause N -m "..."`).

**Disk check, required** (owner, 2026-12-27). At the start the manager writes
the free disk space and the size of the sprint's own folders on the card. At
the close the manager measures again, cleans up what the sprint added, and
writes both numbers and what is kept on the card. The supervisor measures too,
and does not accept the close while the sprint's own growth is unexplained.
Until bashy does this itself (`docs/plan-bashy-fits-a-small-computer.md`), use
`bashy resource system` and the size of the sprint's folders.

Until the quick check of todo `e4d4bc4ddf8e` exists, manager and supervisor both
read `bashy sprint prune N`, `bashy weave prune`, `bashy claim list`, and the
branches of each repository the sprint pushed to.

Nothing is deleted that the sprint did not make, and nothing that holds work
found nowhere else.

## Who decides what

| Level | Decides | Sends up |
|---|---|---|
| worker | how to do its story | a blocker |
| sprint manager | every technical step of its sprint; accepts on review; closes | a lane conflict, a stall it cannot clear, budget, security |
| steward | dispatch, lanes, stalls, disputes, hygiene and the water mark | budget, security, a go reserved for the person |
| assistant | technical questions from stewards; direction | budget, security, a reserved go, asked alone as one yes or no |
| owner | goals, budget, policy, security, reserved gos | |

### When the steward is unavailable

Escalate to the personal assistant, the agent working directly with the
human owner. If that agent is also managing the sprint, it can resolve
the escalation in its personal assistant role. Record the steward's
availability and the decision on the sprint card.

For a gate slot, check capacity and existing claims and authorize an available
lane. The assigned operator claims it before running work and releases it afterward. This
decision leaves the steward seat unchanged. Budget, security and decisions
reserved for the owner still go to the owner.

## Keeping it in balance

| Rule | Enforced by |
|---|---|
| Open work stays under a water mark sized to measured capacity; at the mark, re-evaluate the goals, then merge, supersede and drop | not built (Sprint 914) |
| Work growing with nothing delivered triggers the same re-evaluation | not built (Sprint 914) |
| The numbers come from `bashy otel`, never from an agent's script | durations and holds built (Sprint 906); delivered, growth and capacity not built |
| A fix to how we work lands in the product as a setting, gate or command | by rule |

## What is not yet enforced, in one list

Sprint 914 (first iteration; it superseded 902): real progress in `bashy agent`, hygiene duty,
water mark, the numbers. Sprint 903: accept is the merge. Sprint 905: the
driver doing prepare and review as above. Sprint 913: the identity and
chain contracts. Until each lands, that row is followed because agents
read this page and the steward is told, which this week showed is not
enough.

## Where the detail is

`design-feedback-loop-graph.md` (the loop as a graph: the event that
enters each state, its exits and the balance),
`reference-conducting-model-2026-12-15.md` (the loop that worked, with a
real brief), `plan-flow-settings.md`, `plan-team-roster-and-rooms.md`,
`design-remote-approval-security.md`, `plan-session-consolidation-2026-12-16.md`,
and the project instructions.
