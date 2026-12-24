---
id: 577ac1a73fd0
kind: task
title: hostguard tests for data relay and store route should go through the real start functions
seq: 1798145994
status: done
priority: p2
labels:
    - security
    - test
    - sprint-973
created: 2026-12-24T20:59:54Z
closed: 2026-12-24T23:28:51.581694Z
---

After the release (Sprint 973 follow-up).

The two small guard tests added with the rc.60 wraps (TestDataRelayGuard in pkg/webconsole, TestStoreRouteGuard in cmd/outpost) wrap a COPY of the one-line guard — hostguard.Wrap(hostguard.Options{}, stub) — not the real listener. They assert the policy (own name passes, foreign Host 403, foreign Origin 403) but would not catch a future edit that drops the Wrap from the real start path.

Change them to exercise the real servers:
- data relay: drive startDataRelay (give it a *shapedApp whose upstream is a fake httptest member server), hit the returned *http.Server.
- store route: drive serveStoreRoute (or storeRouteHandler behind the real net.Listen), with a fake resolver.

Then the test fails if the wrap is removed from the actual listener, not only from a copy.

Context: Sprint 973 rc.60 host-guard work; the wraps themselves were probed green on built binaries.
