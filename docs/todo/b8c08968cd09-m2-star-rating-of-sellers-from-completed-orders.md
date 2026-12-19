---
id: b8c08968cd09
kind: feature
title: M2 star rating of sellers from completed orders
seq: 4909
status: todo
priority: p1
labels:
    - marketplace
created: 2026-12-19T18:33:52.644313Z
sprint: 939
sprint_id: 5790ef9d-2bd5-5259-87df-af651e8e3bf3
sprint_title: 'Agentic marketplace: publish and find items, star ratings'
---

Story 2 of docs/plan-agentic-marketplace.md. bashy directory rate SELLER --order RECEIPT --stars 1-5 [--comment], once per closed dhnt.order/v1 receipt, only by its buyer, signed, confirmed by the person. Seller reply, report-and-delist on a rating. Hub serves average, count, distinct buyers, recent comments on the seller card and in search. Self-dealing (seller account or same circle) not counted. apps order close offers the rating next. Tests: no receipt refused, second rating refused, self-dealing not counted, reply cannot remove.
