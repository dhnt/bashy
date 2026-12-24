---
id: 7ba109de2626
kind: test
title: agentos baseline failure in TestConfirmHarnessLoop
seq: 4833
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:40:59.76188Z
closed: 2026-12-24T10:17:54.695405Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestConfirmHarnessLoop failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing. Compare isolation against running after TestAgentIdentityGate cases.
