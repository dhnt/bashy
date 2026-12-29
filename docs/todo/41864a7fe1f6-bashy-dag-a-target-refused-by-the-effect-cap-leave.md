---
id: 41864a7fe1f6
kind: bug
title: 'bashy dag: a target refused by the effect cap leaves its program running'
seq: 1798146245
status: todo
priority: p2
labels:
    - dag
created: 2026-12-29T09:54:14.017627Z
---

Seen 2026-12-29: bashy dag -f shapeware/today-chat/dag.md test printed 'effect cap: target "test": "sh" needs unknown not in Effects' and ended, but judge.sh and its children ran on for 45 minutes without a parent and doubled the load. Expected: a refused target starts nothing, or everything it started is stopped.
