---
id: 16b34c20d213
kind: bug
title: 'bashy claim: a successful claim reads like a refusal'
seq: 1798146239
status: todo
priority: p2
created: 2026-12-29T08:51:35.679355Z
---

A successful 'bashy claim NAME' prints 'claim: NAME held on HOST by AGENT (lease, epoch N)'. An agent that made the claim itself read this as held by another worker, stopped, and left the claim standing (29 Dec 2026, story 40b0d0b3284c). Wanted: success says it is yours, for example 'claimed: NAME is yours (AGENT), until ...; release with bashy claim release NAME'; a refusal names the other holder and the next step. Accept: a test for both texts.
