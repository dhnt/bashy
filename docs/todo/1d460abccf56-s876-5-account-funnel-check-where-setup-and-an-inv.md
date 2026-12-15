---
id: 1d460abccf56
kind: test
title: 'S876-5 Account funnel check: where setup and an invitation create a dhnt.io account, and where a person drops out'
seq: 4458
status: todo
priority: p1
labels:
    - release
created: 2026-12-15T00:01:40.704497Z
sprint: 886
sprint_id: b34f1d9f-50e4-5e02-9d47-405753d923e0
sprint_title: 'Members'' directory, first slice: find a person or an app by need'
---

Problem: it is assumed, not checked, that the two routes to an account work end to end: (1) the bare-link setup (tell your assistant: set up bashy from dhnt.io) in each verified assistant, and (2) an invitation to a shared app or room. A star does not produce an account, because bashy runs without one.

Behavior: in a sandbox with a fake person, run both routes and record for each step whether an account is created and where a person would stop. Also check that someone who opens a shared app by link sees a route to their own copy and account. Fix blockers only; anything larger becomes its own todo.

Verification: one evidence record per route and assistant, using the existing sandbox e2e runners; no real account and no live person. No new mechanism.
