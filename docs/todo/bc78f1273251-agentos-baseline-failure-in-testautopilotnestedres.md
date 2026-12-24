---
id: bc78f1273251
kind: test
title: agentos baseline failure in TestAutopilotNestedResume
seq: 4826
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:40:56.775999Z
closed: 2026-12-24T10:18:17.521234Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestAutopilotNestedResume failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing. Compare isolation against running after TestAgentIdentityGate cases.
