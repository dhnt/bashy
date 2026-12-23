---
id: d9acbaacde2a
kind: test
title: 'M3 automated market end to end: shop + one-item seller + buyer agent, sandbox'
seq: 4910
status: done
priority: p1
labels:
    - marketplace
created: 2026-12-19T18:33:53.216447Z
assignee: codex-gpt6.3-astra
sprint: 939
sprint_id: 5790ef9d-2bd5-5259-87df-af651e8e3bf3
sprint_title: 'Agentic marketplace: publish and find items, star ratings'
depends:
    - 748f453db7b9
points: 5
closed: 2026-12-23T21:12:32.5224Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T21:12:08.411176Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

One automated run with fake people and a fake hub, in minutes: a shop and a one-item seller publish; a buyer's agent searches, re-checks both prices at the sellers, compares, gets one budget decision answered on the person's behalf by the test, orders, and closes. A withdrawn item disappears from search. Assert the hub holds no catalog body, order contents or contact details.
Cut: ratings, the feedback question, the kb page.

## Original scope (background only)

Story 3 of docs/plan-agentic-marketplace.md. Fake people, minutes, gate host sandbox. Shop + one-item seller publish; buyer agent from a bare dhnt.io link searches, re-checks at sellers, compares, one budget decision answered on behalf, orders, pickup closes; feedback question appears in buyer Today, buyer answers, rating shows in next search; a report delists a listing. Assert hub holds only seller entry, item pointers, edges, answers (no catalog body, order contents, contact) and a second buyer sees neither the first buyer's edge nor question. Answers whether apps compare reads directory results directly. kb page: sell and buy with your agent.
