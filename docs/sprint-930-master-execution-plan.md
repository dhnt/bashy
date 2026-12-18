# Sprint 930 master execution plan: bounded auto evolve, second cut

Date: 2026-12-18. Status: reviewed, in backlog, not started. The owner
asked for a sprint from the five todos Sprint 929 left for later, and for
its review. The review kept two small parts and held the rest.

## Goal

The values that gate unattended work mean one thing to every seat, and a
supervised sprint cannot grow after handoff.

## The review, step one: what inspection found

Inspected at yoke `75954d05` and bashy `699f7a9a`, the heads of both on
2026-12-18. The owner asked for a second inspection the same day in case
the source had moved; it had not, but the second pass corrected two
things in the first (see below). Whoever dispatches re-inspects if either
head has moved past those revisions.

| Todo | Asked for | Found at source | Result |
|---|---|---|---|
| F2.1b `0a193b95` | intake fields in frontmatter; one identity helper for older routes | tier and ref are body lines read by one caller; the count was moved on purpose to a host tally so repeats do not churn the committed file (`yoke/pkg/issue/intake.go`) | held: no defect it would fix |
| F2.4b `0e14013e` | `bashy source add`, `rm`, `test` | no declared intake rule exists on the dev box; `source ls` and `watch --rules FILE` cover listing and preview | held: no need seen |
| F2.5b `0c01d32b` | severity word, rule-file grading, no automatic p0, written meaning of levels | the triage brief asks for "priority p0-p3 and positive integer points"; the levels have no written meaning anywhere; a point does (`yoke/pkg/ladder/story.go`) but triage is not told it and accepts values a launch refuses | one part taken: S930.1 |
| S851.9b `d0d46930` | the other spree checks | the first cut has run on no real change yet | held: its own rule is to wait |
| S929.4b `e23468d4` | lock, no story added to a running sprint, test-level table, review record | all three link routes call one hook, `prepareTodoSprint` (`yoke/pkg/weave/sprint_story_link.go`), which never looks at the sprint's state; the lock is already true by construction | one part taken: S930.2 |

One correction came out of the inspection. F2.5b said the automatic p0 on
runtime reports was a cause of the 67 open p0 items. On 2026-12-18 no
open p0 item came from intake. The claim was wrong and is corrected on
the todo.

The second inspection corrected two things in the first draft of the
stories:

- **A point already has a meaning.** The first draft defined one point as
  about half an hour of agent work. The code says otherwise: the ladder
  estimates 5, 8, 12, 20 and 30 minutes for 1, 2, 3, 5 and 8 points, and a
  run's ceiling is four times that. S930.1 now cites the ladder, and adds
  a defect the first pass missed: triage accepts any positive number of
  points, and a launch then refuses anything off the scale.
- **One hook, not two call sites.** The first draft put the refusal in the
  two link sites of the todo command and left a third route, meet adopt,
  unchecked. All three already call `prepareTodoSprint`; S930.2 now puts
  the check there.

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S930.2 `00314471` no story joins a supervised running sprint | 1 | yoke | unit | tests, and a short review by another vendor |
| 2 | S930.1 `a16f1ee7` triage levels defined: the meaning of p0-p3, and triage uses the existing point scale | 1 | yoke, bashy | unit | tests |

The stories are independent. Story 1 goes first because it closes the
failure that stopped auto evolve: work added to a sprint already under
way.

## Spec: cost, tests, judge

- **Cost.** Two points. Expected 1 hour, hard stop 2 hours. Basis: the
  ladder estimates 5 minutes for a one-point story, and Sprint 929 bore it
  out (six stories, ten points, about 30 minutes from start to the last
  submission, against a ladder estimate of 43). Its close gate took about
  50 minutes. So about 10 minutes of story work and the same close gate,
  doubled for the hard stop.
- **Tests.** Unit tests of the touched packages. The full gate once at
  close, every failure compared by name with the pre-sprint commits on
  the same lane; the 28 known `agentos` failures and the one in yoke
  `shape` are the baseline, not a target.
- **Judge.** Passing tests decide. Story 1 changes what an agent may do to
  a running sprint, so it also gets one short review by another vendor.
  The reviewer reads the whole function a change sits in. Acceptance is
  recorded by the manager on the reviewer's verdict
  (`bashy sprint review-result`).
- **Agent identity.** Neither story is expected to touch the front door.
  If a change lands in `bashy/internal/agentos/agentos.go`, `yoke/pkg/bus`
  or `yoke/pkg/principal`, the agent-identity judge runs at close.

## Handoff notes

- Dispatch through `bashy sprint supervise 930` with `--trims`,
  `--estimate`, `--brief`, `--judge`, `--tests unit` and `--max 2h`.
  This is the first sprint to use the gate and the hard stop Sprint 929
  built, so say on the thread how they behaved.
- Start on current heads; yoke pushed before the bashy pin. A bashy pin
  bump also moves the nested `bashy/yoke/go.mod` and the source mount
  record in `internal/agentos/src_mount.go`; `bashy mod sync` covers
  neither (todos `8e332083`, `c466aa42`).
- Commit each story whole before submitting it, and do not push a story
  to a shared main line before its review where a review is owed.
- No containers, virtual machines or heavy suites on the dev box.
- Root cause before any fix. Findings are filed with a parent and no
  sprint.
- Every new error names the cause and the command that fixes it.
- No deploy.

## Step three of the review: practice and research

Nothing needed a fresh search. Defining priority levels by the response
they call for, and refusing changes to a scope once it is agreed, are
common practice. The level meanings in S930.1 are the ones the owner
agreed on 2026-12-18; the point scale is the one already in the code.

## Not checked

- How `sprint supervise` behaves from an interactive session that holds no
  steward-issued supervisor lease; Sprint 929 was handed off with
  `sprint handoff` for that reason.
