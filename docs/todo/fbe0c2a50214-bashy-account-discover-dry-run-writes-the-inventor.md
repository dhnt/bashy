---
id: fbe0c2a50214
kind: bug
title: bashy account discover --dry-run writes the inventory through the cloudbox observation hook
seq: 4998
status: done
priority: p1
labels:
    - account
reporter: claude
created: 2026-12-21T19:04:24.597455Z
assignee: agy-gemini4-carbon
sprint: 953
sprint_id: 7ea804c4-e03b-5c1e-8168-dc98264193b0
sprint_title: 'bashy account: fix the inspection findings, then the registered-command rule for credentials'
points: 2
closed: 2026-12-23T20:46:19.25071Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T20:46:03.103012Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

As written: the failing test first, then the smallest fix.

## Original scope (background only)

Found by code reading on 2026-12-21; not yet reproduced at run time.

discover skips store.Observe on a dry run (yoke/pkg/accounts/cmd.go:541-555), but the cloudbox adapter's Discover always calls recordProven, which calls accounts.ObserveSuccess (yoke/pkg/accounts/adapters/cloudbox/cloudbox.go:651,655,698). That writes through the hook's store and does not know about --dry-run. With a working outpost profile, a dry run adds or updates cloudbox records.

No test covers a dry run with the real cloudbox adapter; cmd_test.go uses an injected registry.

Acceptance: a test runs discover --dry-run with the real cloudbox adapter over a fake proven profile and the store file is unchanged; the fix follows the root cause that test shows.
