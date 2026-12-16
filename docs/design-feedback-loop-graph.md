# The autonomous feedback loop as a graph

Owner direction, 2026-12-16: draw the loop, make sure every state is
entered by a named event, and that the loop is balanced (work in sprints
against what comes in). General for any outpost.

Legend for "enforced by": **built** (a gate or duty in bashy today),
**914** (first iteration, Sprint 914), **903** or **913** (in progress),
**later** (second iteration, in the backlog), **hand** (a person or an
agent has to remember).

## The graph

```mermaid
flowchart LR
  subgraph Intake
    P[person's direction]
    F[findings from use: feedback, refused flags, errors]
    S[stalls and reaped sprints]
    R[review and retro findings]
  end
  P --> T{triage}
  F --> T
  S --> T
  R --> T
  T -->|duplicate, irrelevant| X[closed with reason]
  T -->|of value| B[(backlog)]
  B -->|prepare| RD[ready]
  RD -->|a lane is free AND the mark is not raised| D[in progress]
  D -->|submit| SB[submitted]
  SB -->|review by another vendor, manager accepts| M[merged]
  SB -->|changes requested| D
  M -->|all stories of the sprint done| C[sprint closed]
  C --> U[in use]
  U --> F
  D -->|no output for the stall time, or past its box| ST[stalled]
  ST -->|nudge answered| D
  ST -->|no response: reap, save, park| PK[parked]
  PK -->|review as new| T
  D -. open work outgrows delivery .-> H[hold new starts]
  RD -. hold .-> H
  H -->|replan| SP[supersede / unsprint]
  SP --> B
  SP --> X
```

## Every state and what puts work into it

| State | Entered when | Who | Enforced by |
|---|---|---|---|
| triage | anything arrives: a direction, a finding, a stall, a review result | steward | built (the triage duty) for findings; hand for directions |
| closed with reason | triage finds a duplicate or something irrelevant; a landed feature removes a story; superseded | steward, manager | hand today; 914 (W4) for superseded |
| backlog | triage keeps it; unsprinted from a sprint; carried out of a superseded sprint | steward | built (a story needs no sprint) |
| ready | prepared: checked against what exists, triaged, sized, briefed | whoever dispatches | built (the `ready` state and its verb) |
| in progress | a ready story is dispatched | manager, steward | built (the gate refuses a story that is not ready); the condition "a lane is free and the mark is not raised" is 914 (W3) for the mark, later for lanes |
| submitted | the worker hands in its evidence | worker | built |
| merged | a reviewer of another vendor approves and the manager accepts, then pushes and pins | manager | accept: built; merge in the same act: 903 |
| sprint closed | every story of the sprint is done and merged | manager, else steward | 914 (W3) |
| in use | the build that carries it is installed | release | hand (no deploy per sprint; a train on the owner's go) |
| stalled | no output for the stall time, or past the sprint's box with no extension | steward | flagging: built; acting: 914 (W2) |
| parked | a stall got no response: reaped with work saved | steward | 914 (W2) |
| hold new starts | open work in sprints above the mark, or work opened with nothing delivered | steward | 914 (W3) |
| supersede or unsprint | the hold led to a replan; a parked sprint was reviewed; the goals changed; two sprints overlap | steward, assistant, owner | 914 (W4) for the action; choosing what to move is hand in the first iteration |

## Every arrow that leaves a state, so nothing is a dead end

| From | Leaves by | If the event never comes |
|---|---|---|
| backlog | prepare, or closed at a replan | it waits; the backlog's own review is later, so today it only grows |
| ready | dispatch | held by the mark; otherwise nothing ages it out (later: a ready story untouched for the set time returns to todo) |
| in progress | submit, stall | stalled catches it (914 W2) |
| submitted | accept, changes requested | a submission with no reviewer and a live manager is the manager's stall (914 W2); with no manager at all it waits (later: the hygiene chase) |
| merged | sprint closes | 914 (W3) |
| stalled | nudge answered, reap | the interval forces one or the other (914 W2) |
| parked | review as new | nothing triggers the review (hand in the first iteration) |
| hold | replan | one item is posted upward; if nobody acts, the hold stays and nothing new starts, which is safe but not self-clearing |

## Balance

Work in sprints is a stock with one way in and three ways out.

| Flow | Event | Measured by |
|---|---|---|
| in | a story is dispatched from ready | marks query: opened |
| out, delivered | a story is merged | marks query: delivered |
| out, unsprinted | moved back to the backlog | marks query, counted apart |
| out, closed | closed with a reason, superseded | marks query, counted apart from delivered |

The loop is balanced when, over the window, delivered is at least what
was opened. Two controls keep it there, and both act on the way in, never
on work in progress:

1. the mark: open stories in sprints above about ten days of delivery
   stops new starts;
2. the trigger: work opened with nothing delivered stops new starts
   whatever the level.

Superseding and unsprinting do not count as delivery, or they would hide
the imbalance the controls watch for.

## Gaps this drawing shows

1. **Parked has no exit event.** A reaped sprint waits until someone
   reviews it. Second iteration: the steward reviews it within a set time.
2. **The hold does not clear itself.** It posts one item and waits.
   Acceptable in a first iteration; the automatic replan is later.
3. **The backlog only grows.** Nothing weighs it until a replan.
4. **A submission with no manager waits.** The first iteration reaps a
   stalled manager's sprint, which covers most of it.
5. **"In use" to "findings" depends on what is installed.** A story is
   merged long before a person uses it, so that edge is slow by design.

None of these needs a new story now: 1 to 4 are the second iteration
already in the backlog, and 5 is the release train.
