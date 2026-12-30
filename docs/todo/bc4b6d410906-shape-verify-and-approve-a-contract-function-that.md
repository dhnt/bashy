---
id: bc4b6d410906
kind: bug
title: 'shape verify and approve: a contract function that no check calls fails with no reason shown'
seq: 1798146313
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-30T09:03:49.561815Z
---

Seen 2026-12-30, build 5650238. contract.bsh declares a function (check) that no file in checks/ calls. Every check passes, but `bashy shape verify APP ID` and `approve` print only "shape: verification failed" with "pass": false and no detail. The sealed evidence file has the cause: "uncalled": ["check"], and no "reason".
Expected (rule: every error says how to fix it): name the uncalled function and the fix, for example call it from a script in checks/ or remove it from contract.bsh.
Reproduce: a shaped app with that contract and one passing check; make any wish with --from, then verify.
