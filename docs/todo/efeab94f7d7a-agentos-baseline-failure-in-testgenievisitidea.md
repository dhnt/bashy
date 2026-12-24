---
id: efeab94f7d7a
kind: test
title: agentos baseline failure in TestGenieVisitIdea
seq: 4843
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:43:22.534088Z
closed: 2026-12-24T10:18:25.171232Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestGenieVisitIdea failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing.
