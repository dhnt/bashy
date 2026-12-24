---
id: 40f1b8c1b7aa
kind: test
title: agentos baseline failure in TestTriageTick
seq: 4850
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:59:00.623718Z
closed: 2026-12-24T10:17:43.381703Z
parent: ed2945e6ca0e
depth: 1
---

Pre-existing in bashy/internal/agentos. TestTriageTick failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing. Compare isolation against running after TestAgentIdentityGate cases.
