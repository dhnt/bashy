# Plan: the steward closes the feedback loop

Filed 2026-12-15 at the owner's request, from the fleet dispatch session
(Sprints 877 and 878). Goal: a finding an agent makes while working reaches
a fix with no person in between, and the loop always ends.

## The gap

In that session every step was done by hand: an agent hit a defect, typed a
todo, the owner said "fix it" or "file a sprint", the agent created the
sprint and leased a manager. Each fix surfaced one or two more findings,
which is how such a loop never ends. The pieces exist: `bashy feedback
request` (intake, deduplicated, with a count), `bashy triage --from
feedback:APP` (Sprint 851), the pool and leases (Sprint 870) and the steward
`supervise` duty (Sprint 873), which leases a supervisor for an item the
approval chain allows. Nothing runs triage on a tick, nothing ties a finding
to the work that surfaced it, and nothing bounds the chain.

## Change (MVP; reuses what exists)

1. **Intake carries its origin.** An agent files a finding with `bashy
   feedback request`, naming the item it was working on. The filed item
   records that parent and its depth: 0 for a request from a person, the
   parent's depth plus 1 otherwise. A repeat merges and raises the count as
   today. Filing never starts work. Agents mostly file with `bashy todo
   add`, so a todo also enters the triage queue when an agent filed it, it
   has no sprint and it names a parent item. A todo a person or a planner
   files (a story, a backlog idea) is already triaged and is left alone.
2. **A steward duty, `triage`,** beside `supervise`. On its tick, when the
   queue holds untriaged items, it leases one triage seat from the pool,
   briefs it with the queue and releases it when the pass ends. The seat is
   a lower band than a manager and, where a binding allows, a different
   vendor from the reporter. An empty queue leases nothing. The seat gives
   each item exactly one outcome: **fix** (priority and size set), **park**
   (waits for more sightings), **known** (known issue with a workaround) or
   **reject**. Triage never fixes. A parked item is promoted for another
   look on its second sighting.
3. **Stop rules decide what `supervise` may start.** A triaged **fix** item
   is allowed without asking only when all of these hold; otherwise it stays
   parked, and a person or the chain decides:
   - priority is p0 or p1;
   - depth is 2 or less;
   - its root request has budget left (default 3 sprints for a root and all
     its descendants);
   - it has not failed its fix three times (then it goes to Needs-you as a
     go/no-go through `bashy ask`).

   The limits are settings with those defaults. A finding made during a fix
   goes back to intake with its parent; it is never added to the running
   sprint.

The loop is three commands on ticks: file, triage, supervise. No new daemon
and no new store.

## Sprint 879 implementation trim

Use `feedback request --ref todo:ID` for a parent in the same list. Other
references keep their existing meaning. An agent uses `todo add --parent ID
--no-sprint` to feed that same queue. The pending triage requests already
read by `team-triage` identify the work. Keep the list location on the
request so the steward can find it from a different working directory.

Reuse the steward schedule and pool. Record one outcome on the existing
todo, using priority and points for a fix and the existing blocked, known
and wontfix states for park, known and reject. Leave the app workflow's
shaping step and the supervisor policy alone. Give the second sighting a
distinct question so the first park decision cannot answer it by precedent.

## Sprint 880 implementation trim

Keep the existing board, supervisor lease and approval chain. The board
already reads closed stories and sprint specs. Count distinct cards linked
by story or `--spec todo:ID` across the same-list parent tree. Reserve a
slot for a leased supervisor until its card appears. No budget ledger.

Use the host supervision policy in `$BASHY_HOME/approve-rules.yaml`.
Only an eligible fix gets a default grant. Item decisions and matching
host rules retain precedence. Count rejected fix deliveries and recurrences
after completion on the todo. A repeat while open costs no attempt. Route
one keyed retry decision to the owner even if the story is still assigned.

## Stories

| | Story | Depends on |
|---|---|---|
| S1 | A filed finding records its parent item and depth | — |
| S2 | Steward duty `triage` leases one triage seat per pass and gives each queued item one outcome | S1 |
| S3 | Stop rules gate which triaged items `supervise` starts: priority floor, depth cap, root budget, three strikes | S1, S2 |

S1 and S2 are Sprint 879. S3 is Sprint 880, after triage passes have been
seen on real items: until it lands nothing triaged starts on its own, so the
first two are safe alone.

## Acceptance

Sprint 879: a finding filed by a fake worker with a parent shows that parent
and depth 1; an agent's parented todo with no sprint enters the queue and a
sprint story does not; on the next tick one triage seat is leased, each
queued item gets one outcome, and the seat is released; a second sighting
promotes a parked item; an empty queue leases nothing; shaping auto off runs
nothing. Each has a test that fails without the change.

Sprint 880: sandbox e2e with fake agents and a fake owner, shaping auto on: a finding
filed by a fake worker at depth 1, p1, is triaged on the next tick and
supervised to done with no person starting anything. A p2 finding is parked.
A depth 3 finding is parked. A fourth sprint under one root is not started.
An item that fails three times reaches the fake owner once as a go/no-go.
With an empty queue no seat is leased. With shaping auto off nothing runs.
Each rule has a test that fails without it.

## Not in this plan

The stage view (`issue flow`, 9ab71e9e), the computed spree check
(413d3d0b), new intake sources (62ae70f0), token or dollar budgets (the
root budget counts sprints only), any release.
