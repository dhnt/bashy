---
id: 4d00816ba0f2
kind: feature
title: 'Shopify Shell to bashy: connector guide, recipe and fake-gateway test'
seq: 5160
status: done
priority: p1
labels:
    - examples
created: 2026-12-24T05:55:10.35976Z
assignee: claude-opus5.6
sprint: 972
sprint_id: f06c6c92-db3b-5615-aabe-6278402c4fab
sprint_title: 'Shopify Shell and Pi: comparison published, both connected in examples, two shaping gaps closed'
closed: 2026-12-24T07:46:29.832755Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-24T07:29:23.955194Z
---

Add examples/shopify-shell/ with a guide, and a shopify-shell entry in internal/agentos/connect_recipes.yaml, so a merchant can add the dhnt gateway in Shell (Settings > Connections > Add custom MCP server; menu path is from a third-party blog, verify it). Done: a fake-gateway test passes (pattern TestGatewayConnectCatalogMuseFakeGateway). Label it unverified until a live store connects. Owner input later: a store and consent on Shell's screen.
