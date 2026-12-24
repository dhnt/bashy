---
id: 3ab8aba89659
kind: test
title: agentos baseline failure in TestFrontDoorPanicFeedback
seq: 4838
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:43:20.444584Z
closed: 2026-12-24T10:17:39.671684Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestFrontDoorPanicFeedback failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing.
