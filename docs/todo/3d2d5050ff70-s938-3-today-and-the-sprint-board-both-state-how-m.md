---
id: 3d2d5050ff70
kind: bug
title: S938.3 today and the sprint board both state how many approvals wait on the owner and the newest one, from one record
seq: 4906
status: done
priority: p1
reporter: qiangli
created: 2026-12-19T17:20:05.159091Z
assignee: pool-3ca2utjm2x5uijg4
sprint: 938
sprint_id: 6c6beb5f-f5c3-5736-b5d4-9f1fa8af5222
sprint_title: 'Owner answers reach the agent that asked: the request names its session, and the answer continues it'
points: 2
closed: 2026-12-19T23:06:40.187844Z
closed_by: pool-3ca2utjm2x5uijg4
submitted_by: pool-3ca2utjm2x5uijg4
submitted: 2026-12-19T22:29:09.323739Z
parent: a75ac15eba74
---

Owner, 2026-12-19: verify whether the urgent approval alert is also on today; if not, add it.

Verified the same day on the dev box. `bashy today` has a "Needs you" line, first on the page, and it reads: "Needs you: 226, RED. Sprint #385 is overdue ... and 225 more." An approval request to the owner was open at the time and nothing in the line said so. So today has the same gap as the sprint board page had (todo 8da3b49d).

Cause, read at yoke `04f623a1`: both views draw one record, the `needs` summary of `bashy sprint agenda --json` (`pkg/weave/sprint_agenda.go`; `needsSummary` in `pkg/webconsole/panel_needs.go`): a count, the worst severity and one line. The count mixes overdue sprints and everything else that waits with the requests that need the owner's decision, and the line names only the worst item.

Wanted: fix it once, in the record. The summary also carries how many requests wait on the owner's decision (the set `bashy approve list` shows as needing the person) and the title and id of the newest one. Today's "Needs you" line then states them ("1 approval waits: TITLE", with `bashy approve show ID`), ahead of the mixed total. The sprint board's needs box reads the same fields; if the ad hoc fix for 8da3b49d computed the count in the page, switch it to the record so the two views cannot disagree.

Must keep working: today with no open request reads as now; the three-second budget of today (it shows the last look while updating); the existing count, severity and line fields keep their meaning for other readers of the record.

A view draws data and nothing else: no markup in the record, no second implementation of the box.

Tests: unit for the record; today's contract test (`examples/today/testdata`) with one open approval and with none. Browser tests of the board box only on the gate host.
