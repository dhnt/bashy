---
id: 16630f14d8cd
kind: feature
title: 'S895 carry-over: design-first redo of the seat watcher (S895.1), then assistant duty (S895.3) and the sandbox test (S895.5)'
seq: 4573
status: todo
priority: p0
created: 2026-12-15T20:39:39.717196Z
---

Carry-over from Sprint 895 (steward decision A+B, 2026-12-15): S895.1 (steward watches its managers), S895.3 (assistant duty) and S895.5 (sandbox test) were not delivered. S1 was rejected three times by the independent cross-vendor review (codex gpt-6.2-sol); the round-0 watcher was withdrawn from bashy (inverse of aef7b1b3, 0a0e0439, bcaad708).

DESIGN FIRST (write a short addendum to docs/plan-accountability-chain.md and get it reviewed before code):
1. Replacement goes only through the card, with compare-and-swap on the card's pool lease: release the stalled seat and lease the successor only if the card still names the stalled lease; never attribute a concurrent dispatcher's lease to a failed handoff (re-review r2 new major 1; M3).
2. Progress from output signals the levels already hold: run/PTY log growth, workspace file changes, commits, card claims and thread entries. Drop CPU sampling (M7 child turnover).
3. Journal the intent before acting and the outcome after; on restart, replay an intent that has no outcome (M8; r2 save-crash window).
4. Deadline = lease age (Session.LeasedAt; yoke sets it since 6fd122a1), checked on a one-minute watch; replace when age >= fresh threshold minus one watch interval, so a never-claimed dispatch is replaced within the fresh time for any lease second (M6). Scheduler: the watch must not queue behind slow duties.
5. Cleanup uses a fresh context, never the expired handoff context (M5).
6. Dispatch-time fallback reads the live steward journal (steward store), not only the JSONL fallback (r2 new major 2).

REUSE: ask.StallThresholds (yoke 7902bfe5; flag > env > rules > 10m/30m); S4 unattended refusal (yoke 6fd122a1/20245d46) and its bashy test 7ed8f012; S2 manager ladder (yoke 7902bfe5, bashy 6f3701cf). Reference code only, not a base: refs/salvage/s895-s1-round1 (ee4d8395), weave run 11 (9f96ca7a, 6b7dddd0), with their 15 TestSuperviseLadder* tests as a starting point.

EVIDENCE: the review texts are /tmp/s895/review/codex-review.md, codex-rereview.md and codex-rereview2.md (copy them into the follow-up's docs before /tmp is cleared), plus the Sprint 895 card review comments.

S3: assistant duty, brief at the S895.3 card (to Muse); build it on the redesigned ladder.
S5: sandbox test, brief drafted (stand-in seats at all three levels, short thresholds via settings, healthy slow task untouched, ladder order, stop limit, S4 refusal); runs last.
Follow-up todos already filed: edb32868 (M3), a6bf005e (M7), b9e0e670 (M8). Fold them into this redesign.

--- Full independent review texts (scrubbed) ---
## codex-review

## S1 — VERDICT: reject

1. **Blocker** `internal/agentos/supervise_progress.go:297` — Manager replacement bypasses sprint handoff. The sprint card keeps the old `PoolLease` and continuity addressed to the old seat. If the replacement finishes and hands back, sprint cleanup can release the old token and leave the replacement leased.
2. **Blocker** `internal/agentos/supervise_duty.go:169` — Ordinary dispatch can bypass the stop limit. With a limit of one, if the replacement dies before claiming, step-in releases it and the next tick reports exhaustion. The ladder then deletes the pending watch, and ordinary dispatch can lease another supervisor for the same backlog item on that tick. The limit test calls `watchSeats` directly and misses this path.
3. **Major** `internal/agentos/supervise_progress.go:248` — A pending replacement ignores current ownership and completion. If a reviewer hands off to a new manager between step-in and reassign, the steward can lease a second manager for the same sprint. The pool’s duplicate guard covers supervisors only.
4. **Major** `internal/agentos/supervise_progress.go:215` — A failed nudge prevents inspection indefinitely. If a dead seat’s chat endpoint rejects steering while its lease remains, every tick retries the nudge and never reaches step-in. The dead-seat test makes steering succeed.
5. **Major** `internal/agentos/supervise_progress.go:297` — Replacement failures can strand work. If S4 refuses the lease after the old manager is released, the attempt consumes budget and the watch disappears, leaving no pending retry or escalation. If the lease succeeds but the brief fails, the unbriefed seat stays leased.
6. **Major** `internal/agentos/supervise_progress.go:172` — The pool-wide inventory mtime can make an old manager lease look new after an unrelated pool write. Even with an accurate dispatch time, one rung per five-minute tick means a fresh dispatch nudged at minute 10 is replaced at minute 20 at the earliest, missing the plan’s 10-minute acceptance target. The order test accepts replacement at minute 21 and only checks the final sequence.
7. **Major** `internal/agentos/supervise_progress.go:179` — The watcher reads card mutations and one PID’s CPU. A healthy manager whose child process is building or committing while the chat PID and card stay quiet can be replaced. The healthy test injects rising CPU from the start and never checks that progress after a nudge resets the ladder.
8. **Major** `internal/agentos/supervise_duty.go:152` — Rung and retry state are saved after the side effects. If the steward exits after leasing a replacement but before saving, the next tick sees the replacement with the old retry count and can exceed the cap. A failed journal write also leaves the rung advanced, so reassign can proceed with a missing nudge entry.

## S6 — VERDICT: accept-with-nits

1. **Minor** `skills/bashy/commands/steward.md:376` and `kb/defaults/pages/working-rules-for-agents-who-decides-what.md:126` — Both passages describe a claim as evidence of presence and as progress. Specify that a **new claim** counts once. A reader could otherwise treat a held claim as ongoing progress and leave a stalled seat alone.
2. **Minor** `skills/bashy/commands/steward.md:387` — The skill names the person’s assistant as the escalation destination. That matches the intended chain, but S1 sends directly to the paired owner’s email. An operator watching the assistant for a stop-limit report would miss it.
3. **Minor** `skills/bashy/commands/steward.md:389` — The literal `--yolo` requirement omits S4’s pool-setting path. An unattended lease can use `yolo: true` in pool settings, including through the steward duty, which has no `--yolo` flag of its own. The documented threshold defaults and environment variable names match S1.

Read-only review. Tests were inspected and not run.

## codex-rereview

| # | Status | Code and test evidence |
|---|---|---|
| 1 · Manager handoff | **CLOSED** | The live path uses `sprint handoff`, which writes the replacement’s `PoolLease` and continuity. The test asserts the reviewer and replacement lease through a stub that only calls `p.Lease`. It leaves card updates and handback cleanup unverified. [supervise_progress.go:452](review/supervise_progress.go:452) · [weave_story.go:1578](~/.bashy/weave/yoke-69a46ea6/workspaces/issue-8/pkg/weave/weave_story.go:1578) · [s1fix.diff:157](review/s1fix.diff:157) |
| 2 · Stop-limit bypass | **CLOSED** | Ordinary dispatch skips the item after the ladder records an attempt or report, even after the pending watch is deleted. The full-tick test asserts the exact rung sequence, zero remaining leases, and one report. [supervise_duty.go:178](review/supervise_duty.go:178) · [supervise_progress.go:519](review/supervise_progress.go:519) · [s1fix.diff:132](review/s1fix.diff:132) |
| 3 · Ownership and completion | **OPEN** | The reread misses a new conductor outside the local pool. A reviewer can take the sprint from a regular session, and the steward can still hand it off and clear that reviewer’s claim. A takeover after the reread also races the handoff. The test asserts no reassignment for a completed card or a holder backed by a local pool lease. [supervise_progress.go:345](review/supervise_progress.go:345) · [supervise_progress.go:429](review/supervise_progress.go:429) · [weave_story.go:1629](~/.bashy/weave/yoke-69a46ea6/workspaces/issue-8/pkg/weave/weave_story.go:1629) · [s1fix.diff:190](review/s1fix.diff:190) |
| 4 · Failed nudge | **CLOSED** | A rejected steer is journaled and advances the rung. The test asserts the failure text and the subsequent step-in and reassign. [supervise_progress.go:206](review/supervise_progress.go:206) · [s1fix.diff:228](review/s1fix.diff:228) |
| 5 · Replacement failures | **OPEN** | The live manager handoff can commit the new lease to the card and then fail to deliver the brief. The steward treats that as a refusal and leaves the unbriefed manager leased. The tests assert refusal, escalation, retry, and failed-brief cleanup on the supervisor path only. [supervise_progress.go:379](review/supervise_progress.go:379) · [weave_story.go:1644](~/.bashy/weave/yoke-69a46ea6/workspaces/issue-8/pkg/weave/weave_story.go:1644) · [s1fix.diff:251](review/s1fix.diff:251) · [s1fix.diff:291](review/s1fix.diff:291) |
| 6 · Fresh-dispatch timing | **OPEN** | A lease at 12:01 with duty ticks at 12:05, 12:10, and 12:15 is nudged at 12:10 and replaced at age 14 minutes. Legacy leases with zero `LeasedAt` still use the pool-wide mtime. The tests assert rung timing on aligned ticks and cover populated `LeasedAt`. [supervise_duty.go:26](review/supervise_duty.go:26) · [supervise_progress.go:197](review/supervise_progress.go:197) · [supervise_progress.go:291](review/supervise_progress.go:291) · [s1fix.diff:411](review/s1fix.diff:411) · [s1fix.diff:913](review/s1fix.diff:913) |
| 7 · Child CPU and ladder reset | **OPEN** | The sampler compares totals for currently live PIDs. When a busy child exits and its successor uses less CPU than the exited child had accumulated, the total can fall despite ongoing work. Repeated child turnover can get a healthy manager replaced. The tests assert progress from a persistent grandchild and a fresh nudge after progress resumes. [supervise_progress.go:187](review/supervise_progress.go:187) · [supervise_progress.go:548](review/supervise_progress.go:548) · [s1fix.diff:359](review/s1fix.diff:359) · [s1fix.diff:393](review/s1fix.diff:393) |
| 8 · Persistence and journaling | **OPEN** | The attempt count is saved before replacement. The successful reassign entry is written after the replacement watch is saved. A crash or journal failure in that gap leaves a durable replacement with no reassign entry and no replay on the next tick. The test asserts only failed-nudge journal recovery. [supervise_progress.go:369](review/supervise_progress.go:369) · [supervise_progress.go:391](review/supervise_progress.go:391) · [s1fix.diff:321](review/s1fix.diff:321) |

**New defects**

- **Blocker — Replacement requires spare capacity.** The band handoff leases the successor before releasing the old manager. A live manager stuck at an approval prompt can occupy the only qualifying slot. Each retry then fails on capacity until the stop limit is spent. The manager test has spare capacity. [supervise_progress.go:229](review/supervise_progress.go:229) · [supervise_progress.go:471](review/supervise_progress.go:471) · [weave_story.go:1549](~/.bashy/weave/yoke-69a46ea6/workspaces/issue-8/pkg/weave/weave_story.go:1549)
- **Major — A progress-save failure skips the supervisor brief.** If the save immediately after leasing fails, the function returns before briefing or releasing the replacement. A crash after that save and before steering leaves the same unbriefed lease. The failed-brief test injects an error only after steering is reached. [supervise_progress.go:386](review/supervise_progress.go:386) · [s1fix.diff:291](review/s1fix.diff:291)

**S1 VERDICT — reject**

## codex-rereview2

**S895.1 round 2 verdict — reject.** I reviewed the code and test assertions read-only. I did not run the tests.

| Finding | Status | Code and test evidence |
|---|---|---|
| Spare-capacity blocker | **CLOSED** | The stalled lease is released before the handoff starts. Two one-slot tests assert replacement on the first attempt and recovery after a failed handoff. Both stub the sprint handoff. [supervise_progress.go:401](review/supervise_progress.go:401) · [s1fix2.diff:183](review/s1fix2.diff:183) · [s1fix2.diff:222](review/s1fix2.diff:222) |
| M5 · Manager brief failure | **OPEN** | The test asserts release, a journal entry, and pending status when a stub leases a manager and returns a steer error. If the live handoff times out after writing the lease but before delivery, cleanup reuses the expired context. The pool refuses the release, yet the journal says the seat was released. The test does not exercise cancellation. [supervise_progress.go:417](review/supervise_progress.go:417) · [supervise_progress.go:547](review/supervise_progress.go:547) · [pool.go:256](~/.bashy/weave/yoke-69a46ea6/workspaces/issue-8/pkg/agentpool/pool.go:256) · [s1fix2.diff:240](review/s1fix2.diff:240) |
| M6 · Fresh-dispatch deadline | **OPEN** | A lease at 12:01:30 is only 9m30s old at the 12:11 watch. The first eligible watch is 12:12, already past the deadline. The live scheduler also runs duties serially and schedules the next run from completion. The test asserts rung order and timing for five whole-minute offsets using direct calls to `superviseTick`. It does not exercise the live scheduler. [supervise_progress.go:197](review/supervise_progress.go:197) · [steward_duties.go:121](~/.bashy/weave/bashy-3f47b2df/workspaces/issue-11/internal/agentos/steward_duties.go:121) · [s1fix2.diff:330](review/s1fix2.diff:330) |
| Progress-save major | **OPEN** | The returned-save-error case is fixed. The test injects that error and asserts the brief, retained lease, and persisted watch. A process exit after the new watch is saved and before `steer` still leaves an unbriefed supervisor recorded as dispatched, with no brief to replay. The test does not exercise restart. [supervise_progress.go:437](review/supervise_progress.go:437) · [s1fix2.diff:284](review/s1fix2.diff:284) |

**Filed follow-ups against [plan acceptance](review/plan.md:63)**

- **M3 (`edb32868`) — breaks acceptance.** A healthy takeover by a conductor outside the pool can be cleared by the stale handoff. The test covers completion and a takeover backed by a local pool lease. [supervise_progress.go:472](review/supervise_progress.go:472) · [weave_story.go:1629](~/.bashy/weave/yoke-69a46ea6/workspaces/issue-8/pkg/weave/weave_story.go:1629) · [s1fix.diff:190](review/s1fix.diff:190)
- **M7 (`a6bf005e`) — breaks acceptance.** A healthy build with rotating child processes can show flat or falling sampled CPU and be replaced. The test asserts progress from a persistent grandchild. [supervise_progress.go:187](review/supervise_progress.go:187) · [supervise_progress.go:588](review/supervise_progress.go:588) · [s1fix.diff:359](review/s1fix.diff:359)
- **M8 (`b9e0e670`) — breaks acceptance.** A successful replacement can persist without the required reassign entry if the journal write fails. The recovery test injects a nudge journal failure. [supervise_progress.go:437](review/supervise_progress.go:437) · [s1fix.diff:321](review/s1fix.diff:321)

**New defects**

- **Major — Failed handoff can release another manager’s lease.** If the handoff is refused while another dispatcher leases a manager for the same sprint, the before/after scan can attribute that lease to the failed handoff. Cleanup then stops the other dispatcher’s manager. The new test creates the lease inside the handoff stub and does not cover concurrent acquisition. [supervise_progress.go:417](review/supervise_progress.go:417) · [supervise_progress.go:504](review/supervise_progress.go:504)
- **Major — Legacy dispatch lookup misses the live steward journal.** With a held steward seat, a successful dispatch entry goes to the steward store. The lookup reads only the fallback JSONL file, so a legacy lease with no `LeasedAt` can start its deadline at first observation despite an existing dispatch entry. The test stubs the lookup. [supervise_progress.go:306](review/supervise_progress.go:306) · [supervise_progress.go:665](review/supervise_progress.go:665) · [s1fix2.diff:372](review/s1fix2.diff:372)
