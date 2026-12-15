---
id: f368b2b3ace3
kind: bug
title: 'S878.1: fleet pool: a leased manager that hands the sprint back leaves its own session recorded as leased'
seq: 4466
status: todo
priority: p1
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T06:18:58.357587Z
sprint: 878
sprint_id: 795e2fc0-3d9a-56ed-b9b2-d1ec50cacb46
sprint_title: 'Fleet pool: clean handback from a leased manager; chat session files follow BASHY_HOME'
---

Found 2026-12-14 on Sprint 877, the first real run of the dispatch: bashy sprint handoff 877 --to band:L4 --vendor codex leased pool-ywlgjoqwgaps6sua (codex:gpt-6.3-astra). It delivered, ran sprint submit and handed back to the reviewer. Afterwards its process was gone but fleet pool status still listed it leased; the next bashy fleet pool reconcile dropped it ('leased session exited; lease dropped', the Gone check from yoke 864ae578), so nothing stayed blocked.

Not traced. Likely the handback releases the seat from inside the leased session, so Stop signals the process that is running the release and the state is never written. Until fixed, a vendor at max 1 refuses the next lease until a reconcile runs. Wanted: the handback release completes (or the next lease reconciles first, which Lease already does for non-workspace requests: confirm).
