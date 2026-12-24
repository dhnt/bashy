---
id: be52cc120ac4
kind: feature
title: 'bashy to a Shopify store: Bash# skill-script over shopify store execute'
seq: 5161
status: done
priority: p1
labels:
    - examples
created: 2026-12-24T05:55:10.713084Z
assignee: claude-opus5.6
sprint: 972
sprint_id: f06c6c92-db3b-5615-aabe-6278402c4fab
sprint_title: 'Shopify Shell and Pi: comparison published, both connected in examples, two shaping gaps closed'
closed: 2026-12-24T07:46:31.639008Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-24T07:36:37.366945Z
---

One Bash# skill-script in examples/shopify-shell/ wrapping the Shopify CLI (MIT) in a fence: shopify store auth, shopify store execute. Shell and the Shopify admin share products, orders and customers. Done: reads products and orders as JSON; read-only by default; --allow-mutations is passed only after the owner's approval; store text is treated as data; an offline test uses a stand-in shopify binary; errors name the fix.
