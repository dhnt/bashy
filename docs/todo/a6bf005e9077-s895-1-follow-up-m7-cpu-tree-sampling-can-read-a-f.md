---
id: a6bf005e9077
kind: bug
title: 'S895.1 follow-up M7: CPU-tree sampling can read a fall when a busy child exits, and a healthy manager with child turnover can be replaced'
seq: 4562
status: todo
priority: p1
created: 2026-12-15T20:22:51.598077Z
---

Re-review of ee4d8395: the sampler sums live PIDs only (supervise_progress.go:187, :548). Fix: count a positive delta per live PID plus any newly seen PID, or use process-tree start-time plus cumulative counters, and treat any child birth as progress.
