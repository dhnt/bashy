---
id: 3047ff761bd4
kind: feature
title: 'S881.1: upkeep core: target record, settings precedence, bashy upkeep status/run/log, run ledger, steward duty'
seq: 4473
status: todo
priority: p1
labels:
    - upkeep
reporter: owner
created: 2026-12-15T14:04:23.665757Z
sprint: 881
sprint_id: c68416d7-32a2-5ce5-b6d6-59685ce065b2
sprint_title: 'Self upkeep: one loop detects and upgrades bashy and what it runs on'
---

Spec: docs/plan-self-upkeep-loop.md. Sections 'The loop', 'Settings' and 'Evident'. One registered target is enough to prove it (bashy, detect only).

Reuse the existing upgraders behind the target record (bashy self update, gotoolchain.Ensure, bashy tool upgrade, shape incoming/pull, the outpost puller); do not rewrite them. Smallest change that closes the story, a test that fails without it. Out of scope: everything under 'Not in this plan', other stories, any release.
