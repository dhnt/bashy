---
id: 8eabae9d3c3a
kind: test
title: agentos baseline failure in TestVerbSynopsisCoversEveryVerb
seq: 4836
status: done
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T22:41:01.029429Z
closed: 2026-12-24T10:18:02.349713Z
parent: 93b2de720fd6
depth: 1
---

Pre-existing in bashy/internal/agentos. TestVerbSynopsisCoversEveryVerb failed on 8fd3574f before Sprint 929 and on 74fd7865 at the same gate lane with Go 1.27.5, GOWORK=off, go test -count=1 -timeout 30m -json ./internal/agentos. Preserve suite order when reproducing.
