---
id: d92011148c3e
kind: bug
title: cloudbox e2e fleet newcomer check expects a scoped bearer to read /api/satellites, which the 12-09 hardening refuses
seq: 4621
status: todo
priority: p2
labels:
    - e2e
    - cloudbox
created: 2026-12-16T04:07:54.754537Z
---

Found by Sprint 899 independent review of the harness fix for todo 0329dc30 (branch s899-harness-0329dc30, a809acc2), not edited there by steward direction. cloudbox script/e2e_fleet/journeys.py:79 (newcomer journey): H.check('{a} can mint a scoped Bearer and use it', F.wire(a, 'GET', '/api/satellites', scopes=('satellites:read',))[0] == 200). GET /api/satellites is an account-session route (hub/internal/server/routes_satellite_master.go:19, DecodeUser group). Since cloudbox db8d58a4 (2026-12-09) ValidateTokenWithScope refuses scoped tokens there with 403 (hub/internal/api/auth.go:70-72), so this check is red by design of the hardening; it was already red before the 0329dc30 fix. Fix in the test: point the 'scoped Bearer works' check at a bearer route that takes that scope (for example a v1 route), keeping the check's intent. Test defect; no product change. Related: 0329dc30.
