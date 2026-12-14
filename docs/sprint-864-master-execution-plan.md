# Sprint 864 master execution plan: no false bypasses; work and mail outlive the seat

Filed 2026-12-14 with owner go on the plan. Two stories, both in yoke
(`pkg/weave` sprint code and the message-board delivery), then a bashy pin
bump. No hub change, no migration. Origin: Sprint 863 (four false "bypass"
thread entries; a regression report to a retired manager that nobody read).

## S1: stop false "bypass" flags

Where: `yoke/pkg/weave/sprint_commit_attribution.go`
(`sprintCommitAttribution`, `sprintCommitIdentityMatches`).

Root cause: the check runs at commit time (commit-msg hook) and again when
pushed commits are scanned (`sha != ""`). Both compare the commit's `Agent:`
identity with the story's assignee *now*. A story that changes hands after a
commit (worker run, then conductor force-claims to review and merge) makes the
later scan flag commits that were correct when made. Sprint 863: three of the
four bypass entries were this; one (a commit with no `Agent:` trailer) was a
real labelling error and must still be flagged.

Fix: accept the commit identity when it is any of
1. the story's current assignee (unchanged);
2. any identity that held the story, read from the claim events already on the
   sprint thread (`<who> claimed story <id> — ...`, written by `sprint claim`
   in `weave_story_claim.go`; also the worker claim `weave start` records);
3. the sprint's conductor (the lease holder / `Owner`), who reviews and merges
   every story.
Everything else is unchanged: a missing `Agent:` (found identity "unknown")
and an identity that never held the story still record a bypass; `must` mode
still refuses.

Tests (pkg/weave, names start TestSprintCommitAttribution):
- worker commit, then conductor force-claim, then range scan: no bypass;
- conductor fix commit on a worker-held story: no bypass;
- commit with no Agent trailer: bypass recorded (as today);
- identity that never held the story: bypass recorded;
- BASHY_SPRINT_ENFORCE=must still refuses the stranger case.

## S2: work and mail outlive the seat (todo 8d5255d3, MVP)

1. `sprint end` records a successor for the seat: the board owner by default,
   or `--successor NAME` (must be a name from `bashy agent list`). Open
   follow-up stories the sprint lists at end get the successor as owner, and
   the thread records it.
2. `bashy mb send <seat>` to a seat whose sprint has ended: deliver to the
   recorded successor and print `forwarded to <successor>: seat <seat> retired
   with sprint #N`. With no successor recorded: exit non-zero with the fix
   (`bashy mb send <board owner>` or `bashy ask`), never a silent "queued on
   the board". A seat with a live sprint is unchanged.
3. Tests: forward to successor; refuse with fix when none; live seat
   unchanged; `sprint end --successor` with an unknown name refused with the
   fix.

Out of scope (back to backlog on 8d5255d3): routing regressions to triage by
commit history; time-based escalation of unread mail; hub-side chat/meet.

## Flow

1. Heads current; claims on yoke and bashy; announce on the board.
2. S1 and S2 in parallel as weave runs in yoke. Brief: no VMs or containers on
   the dev box; targeted tests only (`go test ./pkg/weave -run ...`, the mb
   package); the trailer block exactly once.
3. Conductor review of each diff (assertions and the checks they change), merge.
4. Pin bump: bashy go.mod + `internal/agentos/src_mount.go` srcModulePins,
   then the umbrella gitlinks.
5. Verify: the stories' targeted tests on the dev box; no full suites, no
   gate-host e2e (local CLI behaviour).
6. Close stories; cleanup checklist verified with host git (branches, salvage
   refs, worktrees, /tmp, claims); `sprint end`; report.

## Estimate

| Story | Points | Worker time (measured S863: 3-5 pt stories 3-8 min) | Review + merge |
|---|---|---|---|
| S1 attribution | 3 | 5-15 min | 10-15 min |
| S2 successor + mb forward | 5 | 15-30 min (touches sprint end and mb send) | 15-20 min |
| Pin bump, verify, close, cleanup | - | - | 15-20 min |

Total about 1-1.5 h wall time with S1 and S2 in parallel; most of it is review
and the pin cascade. Risk: S2's mb send path lives in the message-board code,
which other agents also change; rebase before merge.

## Acceptance

S1 and S2 tests green and failing without their change; the four Sprint 863
cases reproduce as no-bypass (three) and bypass (one) in S1's tests; a
message to a retired seat is forwarded or refused with a fix; pins current;
cleanup verified. No deploy (release train).
