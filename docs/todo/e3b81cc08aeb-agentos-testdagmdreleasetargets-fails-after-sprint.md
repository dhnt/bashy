---
id: e3b81cc08aeb
kind: bug
title: agentos TestDagMdReleaseTargets fails after Sprint 850 release closure stages
seq: 4875
status: todo
priority: p2
reporter: instance/eb66c4b2-e917-4023-8594-2347b3d4f7ee
created: 2026-12-19T04:00:11.752158Z
parent: de1ecf7df60b
depth: 1
---

Found during Sprint 931 closing gate on gate lane 3 (Go 1.27.5, GOWORK=off go test -count=1 ./internal/agentos). TestDagMdReleaseTargets passes on pre-sprint bashy 6599f085, b8348f54, and S931.2 9efcd009, and fails starting at Sprint 850 commit 17c7e0cc (merged onto main via 39899cb2 / 31b6ce58) at dag_release_test.go:199 with unexpected release closure preload/verify/receipt stages added in 7a878c82 and 17c7e0cc.
