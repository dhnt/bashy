---
id: 2177be2a486d
kind: test
title: S1004.3 An older bashy and a newer pack share ~/.bashy without loss
seq: 1798146278
status: todo
priority: p1
labels:
    - yoke
created: 2026-12-29T22:01:03.927125Z
sprint: 1004
sprint_id: 2573b450-7b7d-5bf3-892e-d3b35867f326
sprint_title: 'Yoke pack: new yoke features reach a computer without a new bashy'
---

Plan: docs/plan-yoke-pack.md, story 3. After S1004.2. Includes the first bashy that takes packs. Both write messages at once, each reads the other's, undo loses nothing. Also the pack against the released outpost and a stand-in for the hosted service, public wire contract only. Done when both tests run in the pack's release check and fail on a planted break.
