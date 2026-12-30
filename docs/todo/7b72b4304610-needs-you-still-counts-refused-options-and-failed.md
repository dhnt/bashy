---
id: 7b72b4304610
kind: bug
title: Needs you still counts refused options and failed commands of agents
seq: 1798146266
status: todo
priority: p1
created: 2026-12-29T16:04:29.582044Z
---

Follow-up of 3e618b65 (Sprint 996). Measured 29 Dec on a computer in daily use: the agenda says 'Needs you: 1130'. 1035 of the entries could be traced to their record: 552 are automatic records with the label bashy-source (3e618b65 stops counting them), 453 are automatic too (origin feedback:feedback) but have no label: options and commands that agents tried and that bashy refused. A person can do nothing with these either; they hide the few real requests (7 red ones). Not in 3e618b65 on purpose, its limits were set by the reviewer. Decide: an automatic record never counts unless it is p0, whatever its class; it stays in the todo list, and agents or the wish review look after it. Also decide what happens with the old ones (close by age, or group into one line). A new computer starts at 0 but fills up in the same way as soon as agents work on it. Accept: a home with such records and one real request shows 1.

2026-12-29, measured on a fresh Linux home with 2 processors and 4 GB (bashy 4420d2fe): Today stops its own slow reads at its time limit and shows the last saved result; the refresh behind it succeeded 113 of 113 times. The stopped reads end with 141 or, for `apps list`, `apps orders` and `apps wish match`, with 255 (a Go program ended by a signal). 141 and 75 are left out of the automatic defects, 255 from a signal is not. So a new computer gets five automatic todos, and Today shows them as "5 new todos". Wanted too: a read that its caller stopped is no defect, whatever its number; automatic todos are not counted as new todos of the person.

`app exit-1` (157 on the small Linux computer) is no error a person meets. In an empty home the calls that end with 1 are five questions during setup, `app show today` and `app show tasks`, asked before the app is added; "not there yet" answers 1. The number is a counting fault: SweepTelemetry (yoke pkg/feedback/sweep.go) writes its hourly stamp only at the end, after filing in alphabetical order. A process that Today stops earlier leaves no stamp, so the next one counts the same rows again. The counts fall in that order (app 157, apps 35, apps list 16, bashy 5, commands 3), and fetch, peer and profile, which end with 1 far more often (not signed in, no page server), were never reached. That a stopped process causes it is read from the code and the order, not yet shown by a test. Wanted: write the stamp before filing; the sweep then also stops costing time in every command on a small computer.

2026-12-29, same small Linux home, first minute after connecting to a server: Needs you showed 2 grey entries, "repair tasks incident". Cause: Today gave up its one-second read of tasks/today.json while the computer was busy; the console wrote this down as a failure of the app (502, "shaped app server unreachable: context canceled") and proposed a repair. Wanted: a request that its caller stopped is no incident. Test: cancel a request to an app that answers slowly; no incident, no proposal.
