---
id: a3f1b06c29c1
kind: test
title: S961.5 Run the frozen comparison with verified receipts and bounded quota
seq: 5111
status: todo
priority: p3
labels:
    - dhnt-lang
created: 2026-12-23T17:01:25.015844Z
depends:
    - 19f9d323e11d
---

Dry-run broker and all failure gates on synthetic fixtures. Record the approved quota envelope separately before any live run. No paid fallback or use of prior 945 authorizations. Keep reserve and halt on stale quota, drift, missing receipts or unauthorized effects. Log all attempts including probes, failures and aborts separately. Use fresh sessions and distinct nonces. Verify all scheduled assignments and usage, then independently replay and compare hashes before unsealing. No tuning or result-selected retries.

2026-12-28 • Deferred at the owner's word, when Sprint 995 was closed for now. Not started again until the owner picks it up. Its priority was p1.
