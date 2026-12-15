# Plan: every level watches the work it assigned

Owner rule, 2026-12-15. Sprint 895, p0.

## The rule

Whoever assigns work is responsible for it until it is done.

| Level | Watches | Because |
|---|---|---|
| The person's assistant | the stewards of the person's outposts | the steward reports to the assistant |
| A steward | the sprint managers it dispatched | the manager reports to the steward |
| A sprint manager | the workers it assigned | the worker reports to the manager |

At every level the response to stalled work is the same ladder, in order:
**nudge**, then **step in** (find out why and remove the cause), then
**reassign**. Each rung is recorded where the level keeps its record. A
level that cannot fix it tells the level above; only a go, a credential, a
policy or a budget question reaches the person.

## What happened

On 2026-12-15 a steward dispatched a manager for Sprint 886 and recorded
it as working. The seat had been started without unattended approvals and
sat at its first approval prompt for 41 minutes: under four seconds of
processor time, the sprint unclaimed, no file changed, the only seat of
that vendor held. Every duty passed and the pool showed the seat as
leased. Nothing noticed. The assistant found it only because the person
asked for the steward's status. Once told, the steward replaced the
manager within two minutes and now checks each dispatch after five.

## The gaps

1. Nothing measures progress. A lease, a claim and a heartbeat say a seat
   exists, not that work is moving.
2. An unattended caller can create a seat that needs a person at its
   terminal.
3. The assistant seat has no duty at all: it receives what the steward
   forwards and watches nothing.
4. The ladder is nowhere written as something a level must do.

## Change (just enough)

**Progress is one record per assignment**, read by the level above: when
the assignee last claimed, wrote a file, committed, reported or used
processor time. It reuses what the board, the pool and the run log already
hold; no new store.

**Stalled** means no progress for a set time (default 10 minutes for a
fresh dispatch that never claimed, 30 minutes for claimed work with no
output). Both are settings: flag, environment variable, settings file,
shipped default.

| # | Story |
|---|---|
| S1 | Steward: the supervise duty reads the progress record of every manager it dispatched, and walks the ladder on a stall: a nudge on the bus, then a look at the seat (prompt waiting, quota, error), then release and a fresh dispatch. Each rung is a journal entry. A dispatch is checked five minutes after it is made |
| S2 | Sprint manager: the same ladder over its workers, on the sprint card. Where a manager already does part of this, the story closes the gaps and adds the record |
| S3 | Assistant: a duty for whoever holds the assistant seat. It checks each steward it has: seat live, duties passing, directives recorded and acted on, dispatches progressing. Same ladder; a steward it cannot revive is reported to the person in plain words |
| S4 | An unattended caller cannot create a seat that needs a person: the dispatch carries unattended approvals or is refused with the flag to add |
| S5 | Sandbox test with stand-in seats: a stalled worker, a stalled manager and a stalled steward are each found within the set time and each rung of the ladder runs in order; a healthy slow task is not disturbed |
| S6 | The rule in the shipped guidance: the steward skill and the page on who decides what say that the assigner watches, and name the ladder |

The stop rules already in force bound it: a level reassigns a piece of
work at most the configured number of times, then reports upward.

## Acceptance

The sandbox test of S5 passes. On a real outpost a dispatch that never
claims is replaced within the fresh-dispatch time with no person involved,
and the journal shows the three rungs.

## Not in this plan

New seats, new stores, or a change to who may decide what.
