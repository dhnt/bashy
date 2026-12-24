---
id: efe08aa2d450
kind: bug
title: 'System stats: the numbers are right and say why when they are not'
seq: 4460
status: done
priority: p1
created: 2026-12-15T00:22:50.334975Z
assignee: zcode-glm-5.4
sprint: 968
sprint_id: 0ee03783-2440-5f4f-94f5-1ee875e41726
sprint_title: 'Sprint board: clear system stats, one image each'
points: 3
closed: 2026-12-24T06:55:28.435967Z
closed_by: claude-44adbcd5
submitted_by: zcode-glm-5.4
submitted: 2026-12-23T23:44:11.948762Z
---

Scope for Sprint 968 (2026-12-23), checked against today's readings. The original report is below.

Items 1 and 4 have changed: ready for test reads 0 (was 41), agent capacity 51 (was 345). Confirm each and record it; do not rebuild them.

Fix, cause first, one failing test each:
1. "Ready for test" shows an orange 0 with no words. `gauges.yaml` counts rows with `contained: true` and warns on any `contained: false`; 26 finished sprints are in the second group. The stat must say so in its text, for example "26 finished, not in your installed build".
2. Many of those 26 are likely false (item 2 below still occurs in another form): `bashy sprint ready` lists 8-character agent session ids as "Missing" commits, for example on Sprint 964. Find where accepted evidence is read, and take only real commit ids.
3. "Quota left" says only "Unavailable" and "Closed today" says "Model cost unavailable". Give the reason and the command that fixes it, or leave the cost text out when there is no cost to show.
4. Items 3 and 5 below, only if they still occur and are small. Anything larger becomes a todo.

Data only: `yoke/pkg/board/gauges.go`, `gauges.yaml` and their inputs. No drawing change here. More gauges (e53abe2a) are out of scope.

## Original report

Found by the supervisor on the dev box right after Sprint 875 was installed (bashy 7e49453), from bashy steward gauges and bashy sprint ready. The mechanism works; the readings are noisy on a host with history.
1. Ready for test shows 41 with level warning: every done sprint never marked tested, back to the first. The owner cannot use a list of 41. Expected: a baseline. Sprints closed before the first use of the mark are not listed (one command to set the baseline to now, or bashy sprint ready --tested --all-before DATE), so the list starts with what closed after the owner last tested.
2. Sprint #9999 Maintenance is listed as not contained with 'Missing 000000000000, 00010101000000, ...': zero values and dates are read as commits. Expected: only hex commit ids of 7 to 40 characters taken from accepted evidence, and a card with no accepted story is not listed.
3. Waiting for review shows 4 with the oldest at 27281 minutes (19 days): submitted stories on sprints nobody is working. Expected: rows from sprints with a live lease or an event in the last day; older ones belong to a housekeeping count.
4. Agents shows 0 of 345 busy: the capacity figure is not believable for one machine. Find where 345 comes from before changing anything.
5. Closed today shows 103 and 'Model cost unavailable': check what is counted as closed today, and say why cost is missing with the command that fixes it.
Root cause first for each; one failing test per item from a fixture that reproduces the reading.
