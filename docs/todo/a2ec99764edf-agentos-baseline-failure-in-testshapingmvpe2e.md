---
id: a2ec99764edf
kind: test
title: agentos baseline failure in TestShapingMVPE2E
seq: 4845
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:43:23.371166Z
closed: 2026-12-24T10:18:09.979148Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestShapingMVPE2E failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing. Failing subtests on both revisions include TestShapingMVPE2E/intake/feedback.
