---
id: ea5b8d7da0b9
kind: bug
title: 'Starter gate: eleven Riverside rows red on the gate host (genie does not allow the shape approval; delegation refusal reads ''unattributed is an agent'')'
seq: 4795
status: todo
priority: p1
labels:
    - test
reporter: claude-opus5.5
created: 2026-12-18T09:11:05.384711Z
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
---

Found 2026-12-18 by the Sprint 926 full seated runs on the gate host (full-25 and full-26, umbrella 639cf757 / bashy d8ab3b54 / yoke 944c6798). RED by name: recipe-solo, recipe-solo-no-owner-delegation (negative lacks the pending owner-delegation refusal), recipe-aoc, recipe-owner-admin, recipe-visitor-aoc (visitor_triage_candidate: team-triage run exit 1), landing main, no-owner-delegation, no-identity, answering-on, answering-no-delegation, members. GREEN: recipe-paid-work (44/44), recipe-visitor-aoc-questions-off, start-cap, no-approval; paid-work contract judge A-01..A-11. Failing steps: approval_test.go:121 'genie did not allow the approval' (argv approval, source confirm, shape approve starter ...) at owner_approval / approval_by_genie; owner_delegation_test.go:65 refusal text now 'approve: unattributed is an agent and no delegation from owner-c covers approval ...'; then after_change, dispatch_zero_model ([start-cap-reached]) follow. Ruled out: the shared XDG_CACHE_HOME warm cache (removed in bashy d8ab3b54; same result). NOT established: whether these rows were green before Sprint 926 on this venue: at the pre-sprint umbrella 12d8b9a2 the container lane could not build its image at all (apt-get missing in the locked scratch base; fixed by ccf60206), and a bisect with today's harness over the pre-sprint product reported PASS but wrote no evidence, so it does not count. Only Sprint 926 commits (plus bashy 30fa0997, 67011bbd) changed bashy/yoke since then; harness-wide changes: ccf60206 (image: Debian git stage copied over the base), 500aae2a (git trust per command, -buildvcs=false, warm caches), the run-28 WIP in setup_test/app_test/workspace_test. Next: bisect on the gate host running only STARTER_GATE_ONLY=main (about 2 to 5 minutes each) over the harness commits ccf60206, 500aae2a and the run-28 WIP with today's product, writing evidence (make go.work.sum writable for uid 10001 in the bisect clone), then fix where the cause lives. Venue steps are on the Sprint 926 card.
