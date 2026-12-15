---
id: f5f1cb9e94e5
kind: bug
title: 'fleet pool: a lease never becomes ready on the installed build and leaves the started session orphaned'
seq: 4462
status: done
priority: p1
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T04:50:02.306542Z
closed: 2026-12-15T05:07:41.755547Z
---

Found 2026-12-14 verifying todo 3aa7a0bc26e1 on the dev box with installed bashy 8e20584, in an isolated BASHY_HOME with a fake tool:model binding (the fixture of yoke pkg/resources TestSprintBandHandoffPTY), bound with no vendor bounds.

Observed: fleet pool status and reconcile show vendors {min 0, max 1} and start nothing (the on-demand default works). bashy sprint handoff 1 --to band:L4 --reviewer fixture -m BRIEF starts one session, then fails after 30s: 'waiting for steerable pool-ID: context deadline exceeded'. Repeated three times, warm adapter cache included.

Cause (read in code and on the session card, product defect): yoke pkg/resources/agent_pool.go poolReady requires the room card PID to equal the PID the pool launched. The installed bashy runs chat as a separate adapter process (adapters/yoke/chat), so the card carries the adapter's PID, with a steer inbox and a control socket present, and the comparison never matches. The unit test passes because its backend runs chat in the test process.

Second defect: on that timeout the pool kills only the launcher. The adapter chat process and the agent under it stay alive (parent 1), are not in state.json, and do not count against max, so each retry starts another one.

Not verified: a lease with a real vendor binding in the real BASHY_HOME; it goes through the same code path.
