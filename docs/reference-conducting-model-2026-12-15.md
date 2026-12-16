# Reference model: how five sprints closed in minutes on 2026-12-15

Owner direction, 2026-12-16: use that day as the measuring yard and the
reference model, and teach the steward to work the same way. This page is
the model, read from the board's own record. It is general: any steward
or sprint manager, any outpost. Times are UTC.

## The yardstick

| Sprint | Stories | Start | Handed to a worker | Claimed | Submitted | Accepted | Ended | Start to end |
|---|---|---|---|---|---|---|---|---|
| 882 | 2 | 16:37 | 16:38 | 16:38 | 16:45 | 16:54 | 16:54 | 17 min |
| 883 | 1 | 16:54 | 16:55 | 16:55 | 16:58 | 17:02 | 17:03 | 9 min |
| 884 | 1 | 16:57 | 16:59, again 17:03 | 17:04 | 17:07 | 17:13 | 17:21 | 24 min |
| 885 | 1 (five defects) | 17:04 | 17:04 | 17:04 | 17:47 | 17:53 | 17:53 | 49 min |
| 889 | 1 | 18:33 | 18:33 | 18:33 | 18:46 | 18:50 | 18:50 | 17 min |

Targets read off it, to measure any steward or manager against:

| Step | Reference | Target |
|---|---|---|
| Start to handoff | 0 to 2 min | under 5 min, because the brief was written before the start |
| Handoff to claim | under 1 min | 5 min, else replace the worker |
| Claim to submit | 3 to 43 min | a story sized for about 30 min |
| Submit to accept | 4 to 9 min | under 10 min |
| Accept to merged, pinned, ended | 0 to 8 min | same pass |

For contrast, the next day under a steward and managers: submit to accept
took 136 to 384 minutes, and seventeen submissions were waiting at once
(`plan-flow-settings.md`, Baseline).

## What was done, in order

1. **One request, one small sprint.** One or two stories. The card had a
   one-sentence goal and an acceptance that is a sandbox test with
   stand-ins. Written before the sprint was started.
2. **The sprint was read and prepared before it started**: the plan
   section, the code it touches, what already existed, who else was
   working in the same tree.
3. **One worker took the whole sprint.** For a sprint this small the
   worker is also its manager; no layer in between.
4. **The brief carried everything** (anatomy below), so the worker never
   came back to ask.
5. **Claim checked within minutes; an idle worker replaced, not waited
   on.** Sprint 884's first worker claimed and did not move; four minutes
   later the sprint was handed to another, which submitted three minutes
   after that.
6. **Two sprints ran side by side in the same code**, safely, because each
   brief named the other and its files.
7. **The worker's submission was complete**: the exact commits, what was
   pushed and what was not, what was left unchanged, the checks it ran.
8. **Review began the moment the story was submitted**, by the conductor:
   read the test's assertions, run the vet and the story's own tests, try
   it for real where that was possible.
9. **A small defect found at review was fixed by the reviewer on top and
   the story accepted** (Sprint 884: a one-file fix for the macOS case,
   then verified live). Nothing was sent back for what took five minutes
   to fix. Roll forward.
10. **Accept, push, pin and end happened in one pass**, and the end note
    said what merged and what remained.
11. **Next sprint started while the previous one was in review.**

## Anatomy of a brief

Sprint 883's brief, as recorded on its card, with its parts named:

| Part | What the brief said |
|---|---|
| What, in one sentence | "sandbox end-to-end test of the upkeep loop" |
| Where the request is written | the plan document, its story and acceptance, and the limit: "the one target that exists" |
| The story | its id |
| Where to look | the three source files under test and the support they call |
| Exactly what to build | one test, in a sandbox home, with a fake release source and a fake owner, driving: detect, verify, stage, swap at next start, probe; then the failing case: restore, quarantine, a finding filed with its parent, the budget stopping a repeat |
| Hard limits | finishes in minutes; "must NEVER run a real self update or touch the installed binary or the real home" |
| Just enough | "reuse the existing fakes and helpers; no new framework" |
| A decision made in advance | a defect the test exposes: record the root cause, fix it if small, otherwise file it without a sprint |
| The state to start from | "start on current heads", with the two commit ids |
| What to push and what not | push the library; commit the product locally, do not push; no pin bumps, "the reviewer does those" |
| How to commit | explicit paths, never everything; the trailers |

Sprint 884's brief added one more part: **who else is in the tree** ("another
worker is running Sprint 883 in the same checkouts: do not touch its
files").

A brief of this shape is about 1,500 characters. Every sentence is either
something to build, a place to look, a limit, or a decision. None is a
general warning.

## Review is short; tests carry the detail (owner, 2026-12-16)

"Be conscious of the cost and tokens and do not overdo. Review should be
quick and short, as tests are more effective than review. Review should
only focus on overall correctness, design, specs and security."

What prompted it: on 2026-12-16 one story went through three deep
independent reviews of 85,000 to 150,000 tokens each, and three rounds.
On the reference day a review took four to nine minutes.

A review answers four questions and stops:

1. **Spec:** does it do what the story asked, and nothing else?
2. **Design:** is the approach sound and does it reuse what exists?
3. **Security:** can it be abused, or does it weaken a guard?
4. **Tests:** are there tests for the behaviour and the refusals, do they
   assert the thing itself, and did they pass on the gate?

Everything else is the tests' job. A doubt about a detail becomes a
requested test, named in one line, not a paragraph of findings. Limits, as
settings with these defaults: ten minutes; a token budget in proportion to
the change; one round of changes. After that round: accept if the
requested tests exist and pass, with anything left filed as a follow-up
story, or hand the story to a different worker. A deeper security read is
the exception, for changes to a guard, a credential path or an approval,
and it is asked for once, not per round.

## What the conductor did not do

- Did not start more than could be reviewed at once.
- Did not ask the worker to wait for permission between steps.
- Did not send a story back for a defect smaller than the trip.
- Did not wait for a named reviewer; whoever conducted reviewed.
- Did not leave a submitted story for later.

## How a steward is measured against this

Three numbers, hourly: stories closed, the oldest unreviewed submission,
the oldest unanswered question. And for each sprint it dispatches, the
table at the top of this page, filled in. A row slower than the targets
names the step to fix.

## Any premium pair, not one pair (owner, 2026-12-16)

The reference day used one pair: Claude Fable 5.2 conducting, Codex
gpt-6.3-astra working. The workflow must do as well with other premium
models in either seat; a mixed-vendor team is the point of the product.
Nothing in the loop or the brief may lean on one vendor's habits.

It is proven on real work, not on a separate trial. As the queued sprints
run, the conductor and worker seats are rotated across the five vendors
and each sprint's row of the yardstick is recorded with its pair:

| Conductor | Worker | Sprint | Start to end | Submit to accept | Replaced? | Notes |
|---|---|---|---|---|---|---|
| Claude Fable 5.2 | Codex gpt-6.3-astra | 882 to 885, 889 | 9 to 49 min | 4 to 9 min | once | the reference |
| Codex gpt-6.3-astra | (rows added as sprints run) | | | | | |
| Claude Opus 5.5 | | | | | | |
| Gemini (agy) | | | | | | |
| Muse Spark | | | | | | |
| GLM (opencode) | | | | | | |

What "as well" means (owner, 2026-12-16): the best that can be achieved
for that pair of models, not the same figure for every pair. Models differ
in capability and speed. So each pair is compared first with itself: its
rows over time should improve and settle, and the workflow is doing its
job when no time in a pair's row is lost to waiting, an unclear brief, a
late review or a launch fault. The reference targets are the mark to aim
at; a pair that settles short of them with nothing left to remove has
shown its best, and that is recorded as what to expect from it in that
seat.

Rules for the rotation: the reviewer is a different vendor from the
worker; a pair that misses the targets twice is looked at for the cause
(the brief, the tool's launch, the model's band) and the cause is fixed in
the product where it is one; a vendor that cannot take a seat today is
recorded with the reason, not skipped silently. Known at the start: the
pooled GLM seat fails to launch (a model flag the tool rejects), and a
Claude readiness probe reported a sign-in needed while the worker check
said signed in.

## Limits of the reference

Five small sprints, one conductor, one day, one vendor for most workers.
It shows what the loop can do, not that every sprint fits it: Sprint 885
took 49 minutes for five defects in one story and should have been cut.
Larger work is cut until it fits; that cutting is part of preparing.
