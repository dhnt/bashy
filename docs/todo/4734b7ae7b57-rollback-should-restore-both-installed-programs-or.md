---
id: 4734b7ae7b57
kind: bug
title: Rollback should restore both installed programs or explain which one stays
seq: 1798146004
status: todo
priority: p2
created: 2026-12-24T23:14:00.884276Z
---

During Windows upgrade QA, outpost rollback restored Outpost to rc.59 while Bashy stayed on rc.60. Restore the pair or clearly name the unchanged version and give the installer steps to restore both. Check both version outputs after a rollback.
