# The plan-work-review model: retrospective of the 2026-12-14 session

On 2026-12-14 one owner, one reviewer agent and a handful of worker sessions
closed eight sprints and four follow-up todos in about five hours of wall time.
The owner called it the most effective session to date and asked for it to be
codified as the model for future work. This document is the retrospective
(what was done, measured) and the model (how to do it again).

The roles, the loop and the rules below are already partly product: the
`plan-work-review` workflow starter (`bashy/examples/workflow`), `bashy sprint
handoff --to SEAT --reviewer SEAT`, the reviewer wake on submit and the refusal
of self-acceptance all came out of this session (todo `0230db63`).

## 1. What was done, measured

Times are from the sprint board and commit timestamps. "Worker time" runs from
the handoff to the worker's handback (or the todo's close).

| Work | Stories | Reviewer estimate | Worker time | Outcome |
|---|---|---|---|---|
| Sprint 864: no false bypasses; mail outlives the seat | 2 | 60-90 min (plan) | 7 min | 2/2 |
| Todo a03a2bc8: reused-name mail, successor field kept | 1 | 15-25 min | 5.5 min | closed |
| Sprint 865: agents fix agent-tool failures; managed tools upgrade | 4 | 35-45 min (plan said 2.5-3 h) | 35 min | 4/4 |
| Sprint 862: measured durations and a schedule | 2 | 30-40 min | 14 min | 2/2 |
| Todo 4304456d: interrupts, evidence, readable durations | 1 | 13 min | 4.7 min | closed |
| Sprint 859: cross-vendor rendezvous validation | 5 | 75-105 min | 13 min | 5/5, 3 gaps filed |
| Todo 0230db63: the plan-work-review loop itself | 1 | 10-15 min | 11 min | closed |
| Sprint 867: peer messages keep the sender, reach the chain | 2 | 20-30 min | 8 min | 2/2 |
| Sprint 866: find, trust, work (agent experience) | 6 | 40-50 min | 12 min | 6/6 (1 venue waiver) |
| Todo 238d6604: six review follow-ups | 1 | ~5 min (divided by 3) | 8 min | closed |
| Sprint 868: a generated view for any script | 5 | 35-45 min | 18 min (8 of it waiting on a claim) | 5/5 |
| Sprint 869: today gets a way out, stats and links | 2 | 25-35 min | 8 min | 2/2 |

Totals: 8 sprints, 28 stories, 4 follow-up todos. Two sprints ran in parallel
twice (862 with 865; 866 with 867). Review and acceptance took minutes per
sprint. Also in the session: the dev box was brought back from 2.9 GB free to
77 GB, and every repository was left on its default branch at origin head.

### Estimates against measured time

The reviewer's estimates, already based on measured history, were still about
three times too long for a single worker run. The owner's rule of thumb,
"divide the estimate by three", held for 10 of the 12 items. The two exceptions
are instructive, because they show where the floor is:

- Sprint 865 took its full estimate: one story (S4) depended on another (S1),
  so the work ran as two rounds, then the pin cascade.
- Sprint 868 took 18 minutes against 12-15: 8 of them were spent waiting for
  an umbrella claim that a finished session had not released.

Rule: **estimate = measured worker time for that kind of story, divided by
the number of independent lanes, plus one round per dependency step, plus the
serialized pin cascade (about 3 min).** Coding is not the floor; chains,
claims and real-agent lanes are. Real vendor agents driven through a browser
cannot be sped up by the worker (Sprint 859's live lane).

## 2. The model

### Roles (personas, not people)

| Role | Who today | Does | Never |
|---|---|---|---|
| Owner (O) | the person | go/no-go, waivers, policy, budget, credentials | menial work, babysitting sessions |
| Reviewer | one agent | reviews and trims the plan, estimates, hands over, reviews the result, accepts, ends, files follow-ups, steers the workers | writes the sprint's code |
| Worker | one agent session per sprint or todo | takes the sprint, conducts it (may fan out to a fleet), submits, hands the lease back | accepts or ends its own work |

One tool may hold both agent roles; the seats must still be distinct
(`sprint handoff` refuses the same seat for both).

### The loop

1. **Owner asks** ("review sprint N", "file it and hand to codex").
2. **Reviewer reviews the plan at source** (minutes): check what the plan says
   exists, find the gap it really closes, and **trim**. Trims change
   acceptance, not just wording. Examples from this session:
   - fire a paid fixer only on a hard failure, not on a session that merely
     had no turn (865);
   - run a fake-binary closing test on the dev box, not a gate host (865);
   - read history from data that already exists (board threads) instead of new
     spans that would have no history at acceptance (862);
   - drop a feature the owner reversed (A2A, 866);
   - add the missing security rule before work starts (hub never triggers a
     run on the machine, 868).
   Link every story to a goal (cards filed elsewhere often list all stories as
   uncovered). Check every owner decision the card or spec cites against the
   owner's latest word (answered asks, recent owner notes, this conversation):
   a card filed by another session can carry a decision since reversed.
3. **Reviewer estimates** from measured data, divided as above, and says it.
4. **Handoff** with `bashy sprint handoff N --to WORKER --reviewer REVIEWER -m
   BRIEF`. The brief is short and always carries: order and dependencies; the
   venue rules (no VMs or containers on the dev box; hosted code tested only on
   the gate host; targeted tests); `Agent:` trailer on every commit; "submit
   and hand the lease back, do not accept or end"; claim the umbrella for the
   pin bump, rebase, `bashy update`; leave every repo on its default branch.
   Name any parallel session and the files both may touch.
5. **Worker conducts.** It may fan out to a fleet (865 ran four agents of two
   vendors). It records root causes on stories and writes a test that fails
   without each fix.
6. **Reviewer is woken, not polling by hand.** A background watcher on the
   board (or the reviewer wake on submit) fires on the handback. The owner is
   not in the loop.
7. **Review in proportion to risk** (section 3), reading the diff and the
   assertions, rerunning the targeted tests, trying the installed command once.
8. **Accept, end, clean up.** Reviewer takes the sprint, accepts each story
   with a one-line review note, commits the story files, ends the sprint, runs
   the cleanup checklist (section 5).
9. **Fix forward.** Findings that do not block acceptance go into one follow-up
   todo, handed to an idle worker. They are small and fast (5-11 min each
   today).
10. **Report once**, after everything is closed: measured times against
    estimates, what was delivered, what is not done or not confirmed, and the
    owner's pending decisions.

### What the owner decides, and only that

Go/no-go on a sprint; waivers of venue failures (866 S866-6: a signed-out
vendor CLI); policy reversals (A2A no-go); deletions outside the reviewer's
lane (a VM data disk); credentials and third-party accounts (a Meta app);
scoring policy. Everything else is the agents'.

## 3. Review in proportion to risk

Owner rule (2026-12-14): spending hours of review on a problem solved in
minutes is out of proportion; a contained bug fixed later costs less.

| Change | Review |
|---|---|
| Small, reversible, fails loudly (local CLI behaviour, data shape, docs) | skim the diff and assertions, rerun the targeted tests, ship; findings become a follow-up todo |
| Security boundary (identity, authority, approval, relay trust, signing) | read the deciding code: who can cause what. 867: verified seat on every room message, framing set outside participant text, notice only, authority unchanged. 866: both owner signatures required, key mismatch handled. 868: the inline view goes through the same gate as any MCP command; the hub gets a static snapshot |
| Irreversible or shared state (migration, delete, publish, release) | full review before acceptance |
| Silent failure modes | review, because nothing else will catch them |

Review notes go on the accept message, one line each; residual risks are named
there and filed, not argued.

## 4. Coordination rules that kept parallel work safe

- **One session per sprint or todo**, disjoint packages, the overlap named in
  both briefs ("rebase before pushing").
- **Pin bumps are serialized by the umbrella claim.** A claim must be released
  when the work ends; a finished session that keeps it blocks the next one (it
  happened twice). The reviewer checks `bashy claim list` and asks the holder to
  release.
- **Sequence stories that touch the same test** (866 S866-6 waited for 867,
  which was changing the same rendezvous test).
- **Never commit another session's files.** When another session holds the
  umbrella claim, commit only your own paths.
- **Installed binary and cached adapters move together** (`bashy update` after
  every pin bump). An older writer drops fields it does not know from the
  shared board; that was the root cause of a lost field today, found by the
  worker, not by the reviewer's first guess.

## 5. Cleanup checklist at every close

- Repos: every submodule on its default branch at origin head, one branch, one
  worktree, nothing uncommitted (feedback reports the run filed get committed).
- No sprint branches on remotes.
- Temporary files the workers created on the dev box (`/private/tmp/sNNN*`),
  removed when no process holds them.
- Gate-host directories, clones, containers and databases the run created:
  the worker removes them and confirms in one line.
- Claims released.
- Disk checked; the dev box filled to 100% once today from Go build caches and
  worker litter.

## 6. What did not work, and what was done about it

| Friction | Effect | Status |
|---|---|---|
| A worker accepted its own stories within seconds | no independent review; scorecard flags | fixed: reviewer seat refuses self-acceptance (todo 0230db63) |
| A brief typed into a TUI sat unsent | worker idle until the owner pressed Enter | handoff reports the turn state; the false "unconfirmed" is root-caused and fixed in todo ebb4a18f |
| Owner had to say "it is done" | owner babysitting | fixed: reviewer wake on submit; background board watchers |
| Finished sessions kept the umbrella claim | 8 min lost on Sprint 868 | todo ebb4a18f: claims released at handback, submit and todo close; idle time shown |
| A missing `Agent:` trailer zeroes the scorecard | scorecards of 0.000 on good sprints | owner decision 2026-12-14: a bypass costs points instead (todo ebb4a18f) |
| A card carried a decision the owner later reversed | stale "A2A: go" in a spec | reviewer reads the spec against the latest owner word before handoff |
| Hosted code tested on the dev box with a stub overlay | weak evidence for hub changes | the brief now says: hosted tests on the gate host only |
| The reviewer's watcher filters matched the wrong entries three times | false wake-ups | a `sprint wait` / `todo wait` verb replaces ad hoc watchers (todo ebb4a18f) |
| Gate-host cleanup not confirmed by one worker | possible leftovers | checked by the reviewer: nothing left; the brief now asks for a one-line confirmation up front |

## 7. Anti-patterns this session rejected

- Hour-long review blocks for minute-long fixes.
- Estimates from a model's guess instead of measured runs.
- Planning more than the request needs (trims removed scope in four of the
  eight sprints).
- A person typing commands, pressing keys or watching sessions.
- Reporting before everything is closed and clean.

## 8. Using the model

Start from the `plan-work-review` starter in `bashy/examples/workflow`, or run
the loop by hand with `bashy sprint handoff --to --reviewer`, `sprint accept`,
`sprint end` and one follow-up todo per review. The kb page
`plan-work-review-model` carries the short form for any agent on the host.
