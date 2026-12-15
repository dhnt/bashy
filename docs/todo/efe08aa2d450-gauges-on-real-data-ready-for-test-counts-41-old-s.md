---
id: efe08aa2d450
kind: bug
title: 'Gauges on real data: ready-for-test counts 41 old sprints, a maintenance card yields bogus commits, stale review rows, agent capacity 345'
seq: 4460
status: todo
priority: p1
created: 2026-12-15T00:22:50.334975Z
---

Found by the supervisor on the dev box right after Sprint 875 was installed (bashy 7e49453), from bashy steward gauges and bashy sprint ready. The mechanism works; the readings are noisy on a host with history.
1. Ready for test shows 41 with level warning: every done sprint never marked tested, back to the first. The owner cannot use a list of 41. Expected: a baseline. Sprints closed before the first use of the mark are not listed (one command to set the baseline to now, or bashy sprint ready --tested --all-before DATE), so the list starts with what closed after the owner last tested.
2. Sprint #9999 Maintenance is listed as not contained with 'Missing 000000000000, 00010101000000, ...': zero values and dates are read as commits. Expected: only hex commit ids of 7 to 40 characters taken from accepted evidence, and a card with no accepted story is not listed.
3. Waiting for review shows 4 with the oldest at 27281 minutes (19 days): submitted stories on sprints nobody is working. Expected: rows from sprints with a live lease or an event in the last day; older ones belong to a housekeeping count.
4. Agents shows 0 of 345 busy: the capacity figure is not believable for one machine. Find where 345 comes from before changing anything.
5. Closed today shows 103 and 'Model cost unavailable': check what is counted as closed today, and say why cost is missing with the command that fixes it.
Root cause first for each; one failing test per item from a fixture that reproduces the reading.
