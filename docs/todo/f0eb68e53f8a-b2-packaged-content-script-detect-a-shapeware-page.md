---
id: f0eb68e53f8a
kind: feature
title: 'B2: packaged content script: detect a shapeware page, else draw the extension-carried button'
seq: 3991
status: todo
priority: p2
labels:
    - shapeware
    - yoke
    - extension
created: 2026-12-10T17:41:32.563018Z
---

Behaviour: one fixed content script shipped in the extension (no remote code). On a page that announces shapeware (the A2 link) it draws nothing and reports the page's own document; otherwise it draws the button in a shadow root with the extension-carrier mark. Nothing on sign-in, consent or payment pages (existing guard); a site's opt-out marker gives state unavailable; a per-site off switch for the person. No bypass of a site's CSP, sign-in, rate limits or bot checks. Verification: fixture pages (plain, shapeware-enabled, sign-in, opted-out) in the extension e2e on the gate host, Chrome and Edge. Depends on B1 and Sprint 828.

Spec: docs/plan-shapeware-facets-surfaces-runtime.md
