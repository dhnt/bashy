---
id: f368b2b3ace3
kind: bug
title: 'S878.1: fleet pool: a leased manager that hands the sprint back leaves its own session recorded as leased'
seq: 4466
status: done
priority: p1
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T06:18:58.357587Z
assignee: pool-rbstqtsjyaolh3rf
sprint: 878
sprint_id: 795e2fc0-3d9a-56ed-b9b2-d1ec50cacb46
sprint_title: 'Fleet pool: clean handback from a leased manager; chat session files follow BASHY_HOME'
closed: 2026-12-15T08:28:35.546936Z
closed_by: claude-fable5.2
---

Found 2026-12-14 on Sprint 877, the first real run of the dispatch: bashy sprint handoff 877 --to band:L4 --vendor codex leased pool-ywlgjoqwgaps6sua (codex:gpt-6.3-astra). It delivered, ran sprint submit and handed back to the reviewer. Afterwards its process was gone but fleet pool status still listed it leased; the next bashy fleet pool reconcile dropped it ('leased session exited; lease dropped', the Gone check from yoke 864ae578), so nothing stayed blocked.

Not traced. Likely the handback releases the seat from inside the leased session, so Stop signals the process that is running the release and the state is never written. Until fixed, a vendor at max 1 refuses the next lease until a reconcile runs. Wanted: the handback release completes (or the next lease reconciles first, which Lease already does for non-workspace requests: confirm).

ROOT CAUSE (2026-12-15, pool-rbstqtsjyaolh3rf; classified: product defect, yoke pkg/agentpool):
The handback (bashy sprint handoff --to <reviewer>) runs inside the leased session's PTY. It calls releaseSprintSeat(previous) (pkg/weave/sprint_pool.go), which calls Pool.Release (pkg/agentpool/pool.go). Release called Backend.Stop INSIDE p.update, before update reached p.save. poolBackend.Stop (pkg/resources/agent_pool.go) sends SIGINT to the session holder, which has no signal handler and exits at once. The PTY hangs up, and the handoff process (a descendant in that PTY session) dies before p.save. The pool lock is a kernel lock and is freed by the death, but state.json still records the session as leased, and the clone catalog entry stays until a reconcile's Gone check drops both.
Confirmed: Lease does reconcile first for non-workspace requests (lease.go), which is why nothing stayed blocked once a reconcile ran.

FIX: yoke bcd6ab38. Release removes the session and saves state.json before calling Stop, and restores the record if Stop fails, all under the same lock, so the vendor cap is never exceeded. Test TestPoolReleasePersistsBeforeStop (pkg/agentpool) fails without the change (lease still on disk when Stop ran) and passes with it; the next lease at max 1 succeeds at once.
