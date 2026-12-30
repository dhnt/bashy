---
id: 11a6098015d0
kind: bug
title: Opening Today for the first time does not hang a computer with 8 GB of memory
seq: 1798146214
status: done
priority: p0
created: 2026-12-28T12:54:27.761266Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-30T05:12:38.570739Z
closed_by: agy-gemini4-carbon
submitted_by: claude-opus5.6
submitted: 2026-12-30T02:39:01.645026Z
---

Known limit of the last build: opening Today several times while bashy prepares its programs can hang a computer with about 8 GB of memory or less. On Windows the preparation can take 20 minutes or more.

The repair is finished and reviewed, not merged: bashy commits 6693355e7 to 9dad4ab61, five commits, branch rc64-build-queue-2, in a private work copy; base 5d80398ba. Each helper program is built once for all callers, within the free memory. Open point of the review: at most three rebuilds. Not checked: a run on Linux or Windows, and real download failures.

Accept: joined with the present main, its tests pass on macOS, Linux and Windows; on a computer with 8 GB, Today opened five times at once right after an install does not hang it.

2026-12-28 observation on claimed Windows gate host with isolated rc.64 scratch profile: after two Today push probes, 90 scratch-owned adapter and descendant build processes were stopped to keep the host usable. An isolated today install's first schedule list ended context deadline exceeded while the schedule adapter was building. After that adapter warmed, schedule list completed and a repeat install registered three jobs in a few seconds. Wall time and memory were not measured; this is not an 8 GB acceptance test.
