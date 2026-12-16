# Plan: work flows at the speed an outpost can verify

Owner direction, 2026-12-16. Sprint 902.

## Standing (owner, 2026-12-16)

The workflow a steward and its sprint managers run is the backbone of the
chain of command in dhnt bashy. When a startup tries the system, whether
work closes in minutes or sits for hours is what they will judge it by.
So this workflow is honed continuously, and it comes first among product
work, with bugs and blockers:

- its reference is the day it worked (2026-12-15: small sprints, one
  worker each, review on submit, merge at once), now being built in as one
  driver (Sprint 905) inside the flow settings below (Sprint 902);
- its measure is three numbers on every outpost: stories closed per hour,
  the oldest unreviewed submission, and the time from dispatch to merged;
- every day it runs on our own outposts, the slowest step of that day is
  found from those numbers and fixed in the product, as a setting or in
  the driver, never as a habit of ours.

## Why

On 2026-12-16, with a steward, managers and a fleet of five vendors
running, nine sprints were open at once and almost nothing closed in two
hours: 0 of 15, 0 of 20, 1 of 14, 4 of 12, 0 of 1, 0 of 9. The day before,
small sprints handed to one worker each closed in minutes. Causes found:

| Cause | Evidence |
|---|---|
| More started than could be verified | one test gate, held by one sprint; other managers alive and waiting |
| Sprints grew while running | 8 stories became 20; others reached 14 and 15 |
| Every story wanted the full gate | queue at the gate for work a package's own tests would cover |
| Many hands per small change | manager, worker, reviewer and steward for a three-file text change |
| A run with no time limit | a review ran two hours with an empty output |
| Rule changes sent to running work | managers re-edited sprint cards twice in two hours |

## Baseline: the running sprints are the test (owner, 2026-12-16)

No separate trial is run. The sprints already open are the real test of
the workflow, measured as they go, so no time, tokens or money are spent
twice. Read from the board at 06:00 UTC on 2026-12-16:

| Sprint | Run | Stories closed | Submitted | Accepted | Wait from submit to accept (minutes) |
|---|---|---|---|---|---|
| 882 | 12-15, one conductor | 2/2 | 2 | 2 | 9, 9 |
| 883 | 12-15, one conductor | 1/1 | 1 | 1 | 4 |
| 884 | 12-15, one conductor | 1/1 | 1 | 1 | 6 |
| 885 | 12-15, one conductor | 1/1 | 1 | 1 | 6 |
| 889 | 12-15, one conductor | 1/1 | 1 | 1 | 4 |
| 886 | steward and managers | 5/12 | 5 | 5 | 1, 2, 20, 25, 29 |
| 895 | steward and managers | 4/22 | 5 | 4 | 369, 376, 381, 384 |
| 897 | steward and managers | 1/14 | 3 | 1 | 136; two still waiting |
| 896 | steward and managers | 0/9 | 4 | 0 | four still waiting |
| 898 | steward and managers | 0/20 | 8 | 0 | eight still waiting |
| 890, 899, 903 | steward and managers | 0 | 1 each | 0 | one each still waiting |
| 887 | steward and managers | 0/16 | 0 | 0 | nothing submitted in ten hours |

What it says: the work was mostly being done. Seventeen stories were
submitted and sat unaccepted, some in sprints that were then parked. The
day that worked accepted every submission within ten minutes. The slowest
step is the one after the worker finishes: review and accept. That is
what the driver must do the moment a story is submitted, and it is the
first number to watch. Sprint 887 is the other case: sixteen stories and
no submission, the size problem.

The same table is read again after the driver is in use; the comparison
is the result.

## The rule for this plan (owner, 2026-12-16)

What we do on our own outposts is dogfooding. A process fix that lives
only in a message to our steward helps nobody else. Every improvement here
is a **setting with a shipped default** in dhnt bashy, so that any person,
team or organization gets it and can steer it. Our own limits (no tests on
the dev box, a metered link) are our values for those settings, never the
product's behaviour.

## Use case and scope

The settings are general: any person, team or organization, any kind of
work. The use case that orders the work and shapes the test scenario is
the current focus, a CS student and a funded startup, with dhnt inc. as
the real example: one or a few people, a handful of machines of mixed
systems, one of them a laptop that must stay responsive, plan seats across
several vendors, and no operations staff. The shipped defaults are chosen
to be right for that size without anyone setting anything; a larger team
changes the values. Nothing is named, coded or gated for students or
startups.

## Settings

Each follows the usual pattern: flag, environment variable, settings file,
shipped default; set per outpost, per team or per organization; readable
and changeable in plain words through the assistant.

| # | Setting | Shipped default | What it does |
|---|---|---|---|
| F1 | active sprints, and stories waiting for review | as many sprints as there are places to verify work (lanes); a small number waiting for review | the steward starts a sprint only when a lane is free; a waiting sprint holds no seat; when the number of submitted, unreviewed stories reaches the limit nothing new is dispatched until it drains |
| F2 | sprint and story size | a story fits about 30 minutes of agent work; a sprint about five stories | checked at dispatch; a manager cannot add stories to a running sprint, extras go to backlog |
| F3 | what a machine may run | everything | per outpost: heavy tests, builds, containers each allowed or not; work is routed only to machines that allow it. "No tests on the dev box" is this setting on one machine |
| F4 | how much to verify when | per story: the tests of what it touched; per sprint: the full gate once at close, on the queued stories together as they will land | stories stop queueing for the full gate; a failing story is dropped and those behind it retested |
| F5 | small work takes the short path | a change under a set size goes worker, one reviewer of another vendor, merge | no manager for work that needs none |
| F6 | flow numbers | on | per story: wait for a lane, wait for review, dispatch to merged, each recorded with the tool and model in the conductor, worker and reviewer seats; the steward reports them daily and they set the time limit of each kind of run |

Two things need no new setting:

- **A time limit on every run**: Sprint 895 (the stall ladder) already
  owns it; F6 supplies the measured durations it uses.
- **Guidance changes apply to new work**: a change to the shipped rules
  takes effect at the next dispatch and at close; running sprints are not
  re-edited. This is one line in the steward's instructions.

Prior art for these settings: `research-agent-workflow-prior-art-2026-12.md`.

## Stories

| # | Story |
|---|---|
| S1 | F1: the steward starts sprints up to the number of free lanes; a waiting sprint is parked with no seat; the board shows the queue and why |
| S2 | F2: size check at dispatch with the fix named (cut the story, move extras to backlog); a manager's attempt to add a story to a running sprint is refused with the backlog command |
| S3 | F3 and F4: a per-outpost record of what the machine may run; routing honours it; a story's own tests run on an allowed machine at once, the full gate once per sprint at close |
| S4 | F5: the short path for small changes, with the size limit as the setting |
| S5 | F6: the three numbers recorded from what the board and run log already hold; a daily line from the steward; run time limits read from them |

## Acceptance

Sandbox, stand-in agents and two stand-in outposts laid out as a small
startup has them (a laptop that allows no heavy tests, one build machine),
no person: with one
lane, a second sprint waits without a seat and starts when the first
closes; an oversized story is refused at dispatch with the fix; a story's
tests are routed only to the outpost that allows tests; a small change
merges through the short path; the three numbers are reported. Every
setting is changed once through a stand-in assistant and the next decision
follows it.

## Not in this plan

New seats or stores, and any behaviour written for our own machines.
