---
id: e2e61359bfdd
kind: bug
title: Today stream retries a timed-out read every second
seq: 1798146195
status: done
priority: p0
labels:
    - today
created: 2026-12-28T09:07:04.483178Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-29T18:11:57.540622Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T18:02:19.654821Z
---

Seen 2026-12-28 on the dev box under heavy load (load average 40-60).

Related: 4ced5b96795f (Sprint 993) covers the leftover build folders and compiling once. This item is only the retry loop, which multiplies that cost.

Cause, from the code:
- yoke pkg/webconsole/today_stream.go: todayStreamHub.refresh sets h.fetched only after a good read. After a failed or timed-out read (todayReadTimeout, 10 s) the 1 s tick starts another at once, with no backoff.
- A late read also starts `bashy today refresh` (engine.bsh spawnRefresh). The refresh lock is checked only after that process has compiled its own program, so the lock does not save the cost.

Measured: 21 Today runs (8 --json, 13 refresh) in about 25 s; 731 leftover build folders dated in one hour.

Not the main cause of the fseventsd load at the same time: pausing the Today server for 40 s did not lower it.

Expected: a failed read waits, with backoff, before the next; a refresh is not started while one is running. A test covers a read that always times out.

2026-12-28: in Sprint 996 as p0. An unreviewed repair is saved as repairs/bashy-today-retry.patch (base bashy 5d80398ba) and repairs/yoke-today-retry.patch (base yoke 032333e1) in the private hand-off folder keep-991-993-2026-12-28.
