---
id: 7da6c94378f3
kind: bug
title: TestTodayAcceptance needs an identity record when an agent runs it
seq: 1798146242
status: todo
priority: p2
created: 2026-12-29T09:14:07.571637Z
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
---

Run below a detached agent session the test stops with 'an agent id is required'; the same on unchanged main 36a5ed5ff. Cause: the test never registers a launch record, which the identity contract asks for. Repair: local commit on s996-join-2 (Solvei). Accept: all five parts pass when an agent runs the test.
