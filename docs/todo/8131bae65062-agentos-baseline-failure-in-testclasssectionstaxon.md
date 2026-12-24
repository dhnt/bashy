---
id: 8131bae65062
kind: test
title: agentos baseline failure in TestClassSectionsTaxonomy
seq: 4828
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:40:57.67397Z
closed: 2026-12-24T10:17:56.641452Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestClassSectionsTaxonomy failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing.
