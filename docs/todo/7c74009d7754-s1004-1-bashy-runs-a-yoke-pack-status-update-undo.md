---
id: 7c74009d7754
kind: feature
title: 'S1004.1 bashy runs a yoke pack: status, update, undo, and the previous pack as fallback'
seq: 1798146276
status: todo
priority: p1
labels:
    - yoke
created: 2026-12-29T22:01:03.263708Z
sprint: 1004
sprint_id: 2573b450-7b7d-5bf3-892e-d3b35867f326
sprint_title: 'Yoke pack: new yoke features reach a computer without a new bashy'
---

Plan: docs/plan-yoke-pack.md, story 1, rules 1 to 8, and its prior art. Contract first (shapeware/yoke-pack), then code; extend the fleet updater. Done when its judge and the agent-identity judge pass, and a damaged, too new, too old, name-stealing and half-written pack each leave the old one working. Includes the list of commands that stay built in, the bare minimum, each with its reason, and a test that guards it. Report the added start time. Starts after rc.64 is out.
