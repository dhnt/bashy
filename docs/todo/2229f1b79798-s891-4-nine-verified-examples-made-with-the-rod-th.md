---
id: 2229f1b79798
kind: feature
title: 'S891.4: nine verified examples made with the rod, three per kind, chosen to differ in pattern: applications (Slack, Notion, Linear), payment (Stripe, PayPal, a request with no API), cloud (object storage on the S3 API, Cloudflare, a vendor command line)'
seq: 4516
status: todo
priority: p3
labels:
    - integration
    - usecase
reporter: owner
created: 2026-12-15T19:00:05.111274Z
---

Owner, 2026-12-15: a few examples per kind help an agent learn the pattern and add new services itself (few-shot). Spec: docs/plan-student-startup-integrations.md, 'Three examples per kind'. Three per kind, and the three differ on purpose so an agent learns the pattern and not one instance: see the plan's table for what each one teaches. Each is the skill-script the rod produced, kept in examples/ with its contract, a stand-in server test and a catalog entry, and each is thin: two or three read verbs and one acting verb. Made with the rod, not written by hand; a step that needed hand-written code is a friction for S891.2. The first three (Slack, Stripe, object storage) come from the friction run; the other six follow. A live check against a real account runs only where the owner has one and gives a go; it is not acceptance.

Amended 2026-12-15 (owner): open source first and licence compliance, per the plan section of that name. Each example records what it was built from and its licence; no vendor SDK or sample code is copied; the object storage example is verified against an open-source store that speaks the S3 API.
