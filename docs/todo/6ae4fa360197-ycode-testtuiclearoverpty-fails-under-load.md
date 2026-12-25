---
id: 6ae4fa360197
kind: bug
title: ycode TestTUIClearOverPTY fails under load
seq: 1798146020
status: todo
priority: p2
labels:
    - test
created: 2026-12-25T01:23:25.592696Z
---

pkg/ycodecli in ycode. Red once in a full run on 2026-12-24 ('turn ended in' did not appear in time, the turn was still running), green twice alone on the old and the new yoke pin. The wait is a fixed time; it should wait for the end of the turn.
