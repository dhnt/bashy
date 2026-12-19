---
id: 0565dd83e434
kind: feature
title: 'Paid work: one contractor per sprint needs the money verbs on the owner''s side and the claim tied to the bidder'
seq: 4866
status: todo
priority: p1
labels:
    - paid-work
created: 2026-12-19T00:53:06.890538Z
---

Owner decision 2026-12-18: one contractor, one sprint; the owner agent supervises, the contractor agent manages the sprint. Written in bashy/shapeware/paid-work/CONTRACT.md as not yet asserted. Two gaps found at source, each needs the contract changed first and then the code: (1) A-05 gives the range, the accepted bid and the payment record to the sprint manager (yoke/pkg/weave/sprint_budget.go); with a contractor agent as manager it could accept its own bid and record its own payment, so those verbs move to the sprint reviewer, the owner side. (2) A-03 lets any assignee claim a story price; nothing ties the assignee to the accepted bidder. Needs its own review first. Related: af103279daf5.
