---
id: 7a89f2856f9b
kind: test
title: 'Shape KI-2: assert that app data survives a change and a restore'
seq: 5162
status: assigned
priority: p2
labels:
    - shaping
created: 2026-12-24T05:55:11.068931Z
assignee: claude-fc54dc6e
sprint: 972
sprint_id: f06c6c92-db3b-5615-aabe-6278402c4fab
sprint_title: 'Shopify Shell and Pi: comparison published, both connected in examples, two shaping gaps closed'
---

shapeware/shape known issue KI-2: no assertion covers app data across a restore. Spec first: add the assertion to shapeware/shape/CONTRACT.md with a fixture that writes data, then approve, undo and restore, then make the judge pass (bashy dag -f shapeware/shape/dag.md test). Narrower than the closed story E2 (eac13ecfc779). Close KI-2 with the evidence.
