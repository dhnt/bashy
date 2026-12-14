# Plan: the steward runs the supervisor loop

Filed 2026-12-14 at the owner's request, after the plan-work-review session
(`model-plan-work-review-session.md`). It runs after Sprint 872. Goal: a fully
organic, autonomous dhnt/bashy that shapes software for its owners (each a
dhnt account or email) with no person starting any agent.

## The gap

After Sprint 870 a supervisor or manager leases agents from the pool instead
of a person starting them, and after Sprint 872 the lease can reach a member's
outpost in the circle. One manual step is left: somebody starts the
supervisor. On 2026-12-14 that was the owner starting a reviewer session.

## Change (MVP; reuses what exists)

1. **A steward duty, `supervise`,** beside wakeup, health, temp-prune,
   tool-upgrade and resource-alarm. On its tick it picks up work that may run:
   a backlog sprint or todo the owner said go to, or one the default policy
   allows (the approval chain's default rules). For each, it leases a
   supervisor seat from the pool (Sprint 870), at most one supervisor per item
   and within the pool caps.
2. **The supervisor seat runs the plan-work-review loop unattended**, as the
   supervisor skill describes it after todo cfe6e0ce: review and trim the plan
   at source (trims recorded on the card), estimate from measured data, lease a
   manager with `sprint handoff --to band:LN --reviewer SEAT`, wait with
   `sprint wait`, review in proportion to risk, accept, end, clean up, and file
   one follow-up todo.
3. **One report per item to the owner,** on Today and by the owner's mail
   route (Sprint 866 S866-4), after the item is closed. A question only the
   owner can answer goes through the approval chain (`bashy ask`, Needs-you);
   the loop does not wait on anything else.

Nothing new is stored and no new daemon is added: the steward tick, the pool,
leases, `sprint wait`, the approval chain and the mail route all exist by then.

## Stories

| | Story | Depends on |
|---|---|---|
| S1 | Steward duty `supervise` picks runnable work and leases one supervisor per item | Sprint 870, todo cfe6e0ce |
| S2 | The supervisor seat runs the loop unattended to the end | S1, Sprint 870 S870.6 |
| S3 | One report per item to the owner; owner questions only through the approval chain | S2 |

## Acceptance

Sandbox e2e with fake agents and a fake owner: a backlog sprint with an owner
go runs to done with no person starting any agent; the trims, estimate, lease,
review notes, acceptance and cleanup are on the card; exactly one report
reaches the fake owner; an owner-only question reaches the fake owner through
the approval chain and the item waits only for it; a sprint without a go is
not touched. No deploy.

## Not in this plan

Choosing what to build next (that is triage and the proactive genie, Sprint
871); dispatch policy beyond the pool caps (Sprint 870); anything across
owners beyond what Sprint 872 allows.

## Running the duty

The steward checks the board every five minutes while shaping auto is on.
A sprint uses its immutable UUID from `bashy sprint show N --json`. A standalone
todo uses its full ID. To put a specific go decision on Needs-you, replace
`UUID` below or set `item=todo:ID`.

```sh
item=sprint:UUID
bashy approve request --kind approval --at owner \
  --key "supervise:$item" --title "Supervise $item?"
```

Only the owner's recorded allow starts this item. A pending request or
denial takes precedence over standing rules. Without a request the chain
checks host and shipped rules for kind `approval`, source `needs` and labels
`supervise` plus `sprint` or `todo`. The shipped upgrade grant does not
authorize backlog work. Linked stories stay with their sprint.

Enable enough bindings for a supervisor and a separate manager. The pool
checks capacity under its lock. The supervisor reads the skill, edits the
source plan and uses `bashy sprint supervise N --history` for measured
delivery times. It runs `bashy sprint supervise N --trims TEXT --estimate
BASIS --brief BRIEF` to record the plan, lease the manager and wait.
After a timeout, `--resume` checks the original manager and recipient.
Use `--question TEXT --recommend yes` or `--recommend no` for an owner
decision. Repeat the same question to resume a timed-out wait.

The reviewer checks the evidence, records risk, accepts each verified
story and ends the sprint through the normal gates. After cleanup it runs
`bashy sprint supervise N --cleanup SUMMARY --follow-up FINDINGS`. Include
delivery, unfinished work, decisions and cleanup evidence in the summary.
Keep private data out of the report. The next tick releases the supervisor
and Today reads the report from the existing shaping journal. Mail uses
the paired owner's Google account and requires Gmail read and send access.
Check `bashy shape auto log` for report and mail receipts. If delivery fails,
the next tick checks Sent for the item marker before retrying.
