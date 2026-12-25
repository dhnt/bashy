---
id: 6ae4fa360197
kind: bug
title: ycode TestTUIClearOverPTY fails under load
seq: 1798146020
status: done
priority: p2
labels:
    - test
created: 2026-12-25T01:23:25.592696Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T09:42:37.258168Z
closed_by: claude-opus5.6
---

pkg/ycodecli in ycode. Red once in a full run on 2026-12-24 ('turn ended in' did not appear in time, the turn was still running), green twice alone on the old and the new yoke pin. The wait is a fixed time; it should wait for the end of the turn.
