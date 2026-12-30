---
id: 7da6c94378f3
kind: bug
title: TestTodayAcceptance needs an identity record when an agent runs it
seq: 1798146242
status: done
priority: p2
created: 2026-12-29T09:14:07.571637Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-30T02:44:20.185364Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-30T02:39:01.993231Z
---

Run below a detached agent session the test stops with 'an agent id is required'; the same on unchanged main 36a5ed5ff. Cause: the test never registers a launch record, which the identity contract asks for. Repair: local commit on s996-join-2 (Solvei). Accept: all five parts pass when an agent runs the test.
