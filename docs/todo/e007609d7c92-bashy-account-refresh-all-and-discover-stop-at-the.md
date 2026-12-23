---
id: e007609d7c92
kind: bug
title: bashy account refresh --all and discover stop at the first failing account or adapter
seq: 4999
status: done
priority: p1
labels:
    - account
reporter: claude
created: 2026-12-21T19:04:24.856103Z
assignee: agy-gemini4-carbon
sprint: 953
sprint_id: 7ea804c4-e03b-5c1e-8168-dc98264193b0
sprint_title: 'bashy account: fix the inspection findings, then the registered-command rule for credentials'
points: 2
closed: 2026-12-23T20:46:20.571478Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T20:46:03.377208Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

As written.

## Original scope (background only)

Found by code reading on 2026-12-21.

RefreshAll (yoke/pkg/accounts/refresh.go:117-135) skips only ErrUnsupported. Any other error returns at once, after earlier accounts were already written, and the caller gets no list of what was refreshed. One unresolved or broken account therefore blocks refresh for every account after it. The webconsole refresh-all calls the same function.

discover has the same shape (yoke/pkg/accounts/cmd.go:541-554): the first adapter error hides every other adapter's result while earlier writes stay.

Acceptance: with one failing account among several, refresh --all refreshes the others, reports the failed one by id with its safe error code, and exits non-zero; the same for discover across adapters. A test for each.
