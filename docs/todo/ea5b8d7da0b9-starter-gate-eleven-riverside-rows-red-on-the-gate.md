---
id: ea5b8d7da0b9
kind: bug
title: 'Starter gate: eleven Riverside rows red on the gate host (genie does not allow the shape approval; delegation refusal reads ''unattributed is an agent'')'
seq: 4795
status: done
priority: p1
labels:
    - test
reporter: claude-opus5.5
created: 2026-12-18T09:11:05.384711Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T18:34:35.347086Z
closed_by: claude-opus5.5
---

Found 2026-12-18 by the Sprint 926 full seated runs on the gate host (full-25 and full-26, umbrella 639cf757 / bashy d8ab3b54 / yoke 944c6798). RED by name: recipe-solo, recipe-solo-no-owner-delegation (negative lacks the pending owner-delegation refusal), recipe-aoc, recipe-owner-admin, recipe-visitor-aoc (visitor_triage_candidate: team-triage run exit 1), landing main, no-owner-delegation, no-identity, answering-on, answering-no-delegation, members. GREEN: recipe-paid-work (44/44), recipe-visitor-aoc-questions-off, start-cap, no-approval; paid-work contract judge A-01..A-11. Failing steps: approval_test.go:121 'genie did not allow the approval' (argv approval, source confirm, shape approve starter ...) at owner_approval / approval_by_genie; owner_delegation_test.go:65 refusal text now 'approve: unattributed is an agent and no delegation from owner-c covers approval ...'; then after_change, dispatch_zero_model ([start-cap-reached]) follow. Ruled out: the shared XDG_CACHE_HOME warm cache (removed in bashy d8ab3b54; same result). NOT established: whether these rows were green before Sprint 926 on this venue: at the pre-sprint umbrella 12d8b9a2 the container lane could not build its image at all (apt-get missing in the locked scratch base; fixed by ccf60206), and a bisect with today's harness over the pre-sprint product reported PASS but wrote no evidence, so it does not count. Only Sprint 926 commits (plus bashy 30fa0997, 67011bbd) changed bashy/yoke since then; harness-wide changes: ccf60206 (image: Debian git stage copied over the base), 500aae2a (git trust per command, -buildvcs=false, warm caches), the run-28 WIP in setup_test/app_test/workspace_test. Next: bisect on the gate host running only STARTER_GATE_ONLY=main (about 2 to 5 minutes each) over the harness commits ccf60206, 500aae2a and the run-28 WIP with today's product, writing evidence (make go.work.sum writable for uid 10001 in the bisect clone), then fix where the cause lives. Venue steps are on the Sprint 926 card.

## Root cause (bisect on the gate host, 2026-12-18)

Row `main` only, seated container lane, the full-26 clone (umbrella 639cf757, bashy d8ab3b54), evidence written per run:

| Run | yoke | Result |
|---|---|---|
| A (control) | 944c6798 | FAIL 14/15: `approval_by_genie` — `approve: unattributed is an agent and no delegation from owner-c covers approval` (133 s) |
| B | 944c6798 minus 38cecdea | FAIL 6/7: `admin_asks_contractor` — `detached zero-ycode session` (96 s) |
| C | 944c6798 minus 17fbd1e6, 38cecdea, 30dec6f2 | PASS 16/17 (`harness_question_answering_on` NOT_RUN by design; 156 s) |

Cause: the Sprint 912 identity change of 2026-12-16 (yoke 30dec6f2 "roster: ... attribute terminal and assistant messages", then 38cecdea "bus: distinguish supervisor children ..."; 17fbd1e6 builds on them). It removed agent identity declared by environment (`BASHY_AGENT`); a speaker now comes only from a launch record or an attended terminal. The gate starts genie as `BASHY_AGENT=owner-genie bashy genie -- ...` with no launch record and no terminal (approval_test.go, owner_delegation_test.go, question_test.go), so the `approve allow` it runs is unattributed. Not caused by Sprint 926: these commits came in with the yoke pin bump (the pre-sprint bashy pinned yoke 6c1ea989 of 12-15). The earlier note that only Sprint 926 commits changed yoke was wrong.

Classification: the product change is deliberate; the gate's genie launch is out of date (test defect), unless the product has no route for an unattended delegate agent to be attributed, which would be a product gap (sprints must run unattended).
