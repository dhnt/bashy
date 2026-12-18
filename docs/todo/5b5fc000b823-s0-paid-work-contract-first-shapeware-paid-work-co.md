---
id: 5b5fc000b823
kind: test
title: 'S0 Paid-work contract first: shapeware/paid-work CONTRACT.md and judge'
seq: 4779
status: done
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:47.915615Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T00:07:57.62742Z
closed_by: claude-opus5.5
---

Plan docs/plan-paid-work-workflow-e2e.md, story S0. One assertion per rule: claim before approval refused; bid outside range refused; prices never exceed the accepted bid; a story with no weight is not paid; no double payment (replayed payout is one write); with privacy on no amount in any committed file; per venue: freelancer milestone release, PayPal payout, other = owner confirmation; nothing paid without the owner approval; dhnt holds no money. Judge: bashy dag -f shapeware/paid-work/dag.md test. Spec first: lands before S1 code.
