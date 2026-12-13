---
id: 67c658ff67b0
kind: feature
title: 'bashy''s own src trees as shaping targets: shape_wish and the shape_* MCP tools take src/bashy, src/yoke etc.'
seq: 4137
status: done
priority: p1
labels:
    - shapeware
    - vendor-assistants
created: 2026-12-12T04:34:33.368114Z
assignee: codex-gpt6.2-sol
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T13:52:09.845123Z
closed_by: claude-opus5.5-s849
---

Plan gap 1 (docs/plan-shape-bashy-from-vendor-assistants.md). Verify at source first: which targets shape_wish and the other shape_* tools accept today. Then let them address a bashy src tree by name (or register bashy's repos as shapeable targets), reusing the src mechanism (branch, local src pr --test). No new verb. Acceptance on the gate host with a fake vendor client: shape_wish on src/yoke produces a topic branch and a local src pr with the repo's gates.
