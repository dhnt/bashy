---
id: 5752b4ae7cf2
kind: task
title: 'Paid work: confirm the Freelancer.com and PayPal Payouts endpoint shapes at the source before the first real job'
seq: 4805
status: todo
priority: p1
created: 2026-12-18T18:35:33.952676Z
---

Triage 2026-12-23: must be done before the first real payment. The demo uses fakes only.

## Original text

examples/freelancer and examples/paypal (Sprint 926 S2/S3) are proven against loopback fakes only. Before real money: check each endpoint, field and auth header the connectors use (Freelancer projects/bids/award/milestones; PayPal OAuth token and payouts with sender_batch_id) against the providers' public API docs, record the sources on this story, and fix any mismatch in the connector and its fake together.

Note 2026-12-27: c6d232c976a5 (Sprint 988) uses the official Freelancer.com connection or a direct hire, so it needs this check only if it uses one of our own connectors.
