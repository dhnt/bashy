---
id: 81b6e341b8c9
kind: bug
title: Reduce repeated board refresh work across distinct sprint checkouts
seq: 1798146095
status: todo
priority: p2
created: 2026-12-26T19:07:10.937758Z
---

Follow-up to eea855203b67. At 27 open sprints the live agenda sees 11 separate checkout todo stores with 19001 files and 654 host items. A warm visible Today tab polls every 15s. Issue parsing and independent board collection both appear in the single-request sample. Investigate safe reuse across refreshes or a narrower needs-only query. Preserve fresh edits, deletions, and stories active only in a sibling checkout. Benchmark the same eight visible-tab requests over 120 seconds with multiple real-sized stores.
