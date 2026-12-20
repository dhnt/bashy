---
id: 01a2933c-679b-772b-b4ad-36c202ba4035
seq: 83
form: page
type: runbook
title: 'bashy sprint: seat, lease token, start, end, handoff and review without a "detected bypass"'
description: 'Explains the sprint lease and identity that every conductor verb needs, the three ways to start a sprint, the gates on `sprint end`, the handoff sequence and who runs accept versus review-result. WHEN conducting or closing a sprint, a verb is logged "detected bypass", the scorecard auto-fails, `sprint end`, `checkpoint` or `handoff` refuses, or `sprint accept` says "independent review required" (keywords: BASHY_AGENT, BASHY_SPRINT_LEASE_TOKEN, sprint take, sprint start, foreman, sprint end, bus pending, sprint handoff, review-result, directive, goal add)'
tags:
    - sprint
    - lease
    - conductor
    - handoff
    - review
    - scorecard
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:39Z"
---

# bashy sprint: seat, lease, start, end and handoff

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

`bashy sprint` scores how a sprint was conducted. A conductor action taken without the
seat identity and the lease is logged "detected bypass" and auto-fails the manager
scorecard to 0.000, even when the retry succeeds and even with `--dry-run`.

## Always carry the seat and the lease

1. Take the seat: `bashy sprint take N --owner SEAT` (or `sprint start N --owner SEAT --for 72h`).
   Do not pass `--quiet` to `take`; it hides the token.
2. The lease token is shown once and saved under the bashy home as
   `sprint/lease-N-*.token` (older builds: `sprint-evidence/<N>/.lease`).
3. In the same shell, before any sprint, todo or goal verb (assign, accept, checkpoint,
   end, `goal add/link/rm`):
   `export BASHY_AGENT=SEAT`
   `export BASHY_SPRINT_LEASE_TOKEN="$(cat <newest lease-N-*.token>)"`
4. The lease goes stale after about an hour (long gate runs). A stale lease makes
   `sprint checkpoint` and `sprint end` refuse. Run `sprint take N --owner SEAT` again
   right before them and read the newest token file. "lease refreshed" does not prevent
   it going stale.

## Other causes of "detected bypass"

- A story commit without the `Agent: NAME` trailer.
- Manager-direct commits or `weave salvage` for a worker's story.
- Stories delivered by bare subagents instead of linked weave runs. Link runs with
  `sprint link`.
- `bashy weave pull N` run without `BASHY_AGENT=<the run's agent>`; the merge commit is
  attributed to the conductor or "unknown".
- A reviewer running `sprint accept`.
- Seat verbs run from an interactive session beside a managed foreman.

Check the sprint thread for `bypass` entries before `sprint end`.

## Three ways to start, pick one

- `sprint move N doing` activates the card with no managed session.
- `sprint start N --owner SEAT` (no `--instruction`) starts with no foreman, so an
  interactive session can conduct. Some recorded builds launched a managed session on a
  plain start too; if `bashy mb send --as SEAT` is refused with "held live by foreman
  pid ...", a foreman holds the seat.
- `sprint start N --owner SEAT --instruction ...` and `sprint instruct N --instruction ...`
  launch a foreman-managed manager session (`foreman serve sprint-N-manager` plus a
  headless agent). `sprint instruct N` from another manager can launch one on your seat
  (bug 66b5172b).
- The foreman ignores SIGTERM and has no stop verb; a stray one needs `kill -9`. To record
  rules without launching anything, use `sprint comment` or the story text.
- `sprint claim/submit/accept/instruct` need the sprint active, not merely in `doing`.
  `sprint take` only gives the seat. A backlog sprint refuses claim, submit and accept.

## Verb shapes that surprise

- `bashy sprint note` does not exist. Use `sprint comment` or `sprint checkpoint -m`.
- `sprint comment` without `--author` records the lease holder, not the caller
  (bug db118064). Pass `--author`.
- `sprint goal add` takes `--id --text --story` (no positional text). A goal stays
  unchecked until `sprint goal link N GOAL --story ID`.
- Story ids shown by `sprint show` are 8-character prefixes. The full 12-character id is
  in the story file name. A guessed suffix fails with "no issue in the register".
- Edit cards with `bashy sprint edit`, never by hand. Keep the ETA current with
  `bashy sprint checkpoint -m`.
- Do not `sprint claim` a story as manager before dispatch. The worker's claim is then
  refused ("held by <manager>"). Undo with `bashy sprint yield N STORY`.

## Accepting a story

- `sprint accept` needs a prior `sprint submit`. A killed run needs `sprint submit` first;
  an unclaimed story needs `sprint claim`.
- Manager closing a story itself on an active sprint:
  `sprint claim N ID --owner M && sprint submit N ID --as M -m "see note" && sprint accept N ID --no-rating`
- `todo done` is refused for sprint stories. Use `sprint accept`.
- A finished story on a backlog sprint that cannot be accepted is closed wontfix with an
  `Adhoc:` commit trailer.
- `sprint accept` does not check that the run merged, and can stamp the closure only into
  the linked run workspace. When `sprint end` reports a story still assigned, compare the
  run-workspace copy of the story file with the main branch and fix it.

## Review

- A reviewer records `bashy sprint review-result N --story ID --verdict approve`. Only the
  manager runs `sprint accept`.
  A reviewer's `accept` is refused and logs "detected bypass" on the manager's scorecard.
- `sprint accept` checks the caller's identity and the lease. An accept that fails with
  "independent review required" can mean `BASHY_AGENT` is not exported as the registered
  seat name: the session's default identity is an instance id, and
  `sprint take --owner NAME` alone is not enough.
- Waive a review that a passing end-to-end check already proves:
  `bashy sprint directive add N "<owner's reason>" --by operator --preapprove no-review:<short story id>`
  then `bashy sprint accept N STORY -m "<evidence>"`.

## Ending a sprint

- `sprint end N --note "..."` moves the card to done. There is no `-m` and no `--force`.
  `--no-scorecard` skips the scorecard. One recorded build also required `--gate`.
- `sprint stop N --force` only closes the time box.
- `sprint end` refuses while:
  - any linked repo has uncommitted or untracked content (even another session's),
  - a consumer's module pins trail the producer's head (nested modules included), or a
    superproject's submodule pins are not bumped and pushed,
  - the seat has unread bus notifications,
  - a story is still todo or assigned.
- `sprint prune N` (without `--apply`) shows what blocks.
- `bashy bus pending --as SEAT` clears the message gate.
- Story-state files are written into the `--repo` clone. Commit them as `Adhoc:`
  bookkeeping and push, then end.
- `sprint move N done --force --reason "..."` closes over stale pins with the reason on
  the card. `sprint move N done` refuses while a story repo has uncommitted files.

## Handoff

1. Push planning commits.
2. Read `bashy bus pending --as ME`. `sprint handoff` prints "read them first" and stops
   until this is done.
3. `sprint handoff N -m "<brief>"`. The brief is the continuity record: name the first
   item, worker statuses, trees and SHAs, held merges, log locations and pending
   coordination. Check that the last line says "lease released".
4. `bashy claim release` each host claim.
5. The successor runs `sprint take N --owner THEM` and claims the hosts.

- `sprint take`, `inbox` and `mb` with `--watch` (and `--peek` or `send` under a clone
  name) can seat the parent agent, and `take` can hang. Avoid `--watch` during handoff and
  run `take` in the background.

## Handing a sprint to a pool manager

- `bashy sprint handoff N --to band:L4 --vendor VENDOR --yolo --reviewer SEAT -m BRIEF`,
  run in the background.
- Pool bindings come from the fleet pool settings (`$BASHY_HOME/fleet/pool/settings.json`).
- Reach the pool manager with `bashy mb send --to POOLSEAT TEXT` with no `--as` and no
  `BASHY_AGENT`. `--as` is refused ("launch belongs to a different speaker").
  `sprint instruct` cannot reach a pool seat.
- `--yolo` both self-approves tool calls and turns the tool's sandbox off.
- The shipped page `reviewing-a-sprint-handed-to-a-pool-manager-what-the-reviewer-do`
  covers the reviewer's side.
