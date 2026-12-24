---
id: 22facc60bad5
kind: bug
title: Check the sealed Go toolchain before running paid-work in a fresh home
seq: 5141
status: todo
priority: p1
created: 2026-12-24T01:19:58.042565Z
---

The paid-work judge gives A-14 a fresh HOME. TestFreelancerBidLifecycle runs offline and needs the pinned Go artifact in that home. Preflight should stage the verified cache matching go.mod or report the missing toolchain before testing. Retain the offline boundary.
