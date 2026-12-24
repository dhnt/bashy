---
id: a163795b986b
kind: feature
title: 'Pi agent in examples/fleet: tool recipe, guide and offline check'
seq: 5159
status: done
priority: p1
labels:
    - examples
created: 2026-12-24T05:55:10.001137Z
assignee: claude-fc54dc6e
sprint: 972
sprint_id: f06c6c92-db3b-5615-aabe-6278402c4fab
sprint_title: 'Shopify Shell and Pi: comparison published, both connected in examples, two shaping gaps closed'
closed: 2026-12-24T07:46:28.114396Z
closed_by: claude-opus5.6
submitted_by: claude-fc54dc6e
submitted: 2026-12-24T07:17:16.284662Z
---

Add examples/fleet/tools/pi.yaml and a short guide for the Pi coding agent (github.com/earendil-works/pi, MIT, Node 22.19+). Pattern: examples/fleet/tools/crewai.yaml and examples/crewai-crew. Read Pi's docs for the exact print/JSON flags and custom model setup first. Offer bashy to Pi as a skill; MCP is not mentioned in Pi's README. Pi has no permission system: document the confined run. Done: a Pi turn through bashy chat --agent passes offline against the existing fake model. Not Pi Roam.
