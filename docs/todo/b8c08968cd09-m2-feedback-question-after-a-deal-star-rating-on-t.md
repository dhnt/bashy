---
id: b8c08968cd09
kind: feature
title: M2 feedback question after a deal; star rating on the seller entry, follow-style relation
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

Story 2 of docs/plan-agentic-marketplace.md. Closing an order from a listing (apps order close, storefront close) reports the deal with receipt id and seller signature. Hub records a buyer-seller edge (follower pattern, Sprint 841/813; no circle membership) and one pending feedback question. Buyer's agent pulls it into Needs you like a followed feed; buyer confirms 1-5 stars + optional comment; signed answer lands in the seller entry summary. Seller reply, report on an answer, buyer opt-out. Tests: no receipt no question; one answer per receipt; self-dealing not counted; reply cannot remove; one buyer cannot read another's question or edge.
