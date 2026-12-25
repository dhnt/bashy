---
id: cc15c10db272
kind: bug
title: bashy browser extract gives the same selector to different elements
seq: 1798146054
status: todo
priority: p2
labels:
    - browser
created: 2026-12-25T17:19:09.373318Z
---

Seen 2026-12-25 with rc.61 in live mode on a feed page. extract returned the comment button's selector ending in button:nth-of-type(1); clicking it most likely hit the reaction button before it. Another returned selector for a link clicked the author link. Expected: every returned selector matches exactly one element, or click refuses an ambiguous selector. Workaround: select by aria-label or href. Root cause not investigated.
