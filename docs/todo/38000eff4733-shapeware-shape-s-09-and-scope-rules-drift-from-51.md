---
id: 38000eff4733
kind: bug
title: 'shapeware/shape: S-09 and scope rules drift from 513ea85a approve scope'
seq: 4872
status: todo
priority: p2
reporter: instance/eb66c4b2-e917-4023-8594-2347b3d4f7ee
created: 2026-12-19T02:16:29.924075Z
parent: 34f85694f251
depth: 1
---

Root cause: bashy 513ea85a (Sprint #803, Story #3794, 03038fdc0a96) added 'approve' to valid shape scope names in internal/agentos/shape_scope.go ('want edit, shape or approve') and member approval in mcp_site.go/shape_local.go without updating bashy/shapeware/shape/CONTRACT.md (Scope names set on line 21, owner-only approve rule on lines 30/33, and assertion S-09 expecting 'want edit or shape'). Reproduced identically on gate lane 2 at pre-sprint bashy b8348f54 and S931.1 candidate e71c9f08 (all other assertions S-01..S-08 and S-10..S-40 pass). Classification: spec/contract drift defect introduced by 513ea85a; kept untouched in S931.1 per story acceptance ('existing S-01 to S-32 unchanged').
