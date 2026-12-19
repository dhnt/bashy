---
id: 5df97b4b882e
kind: bug
title: agentos TestBashyBuildOfflineShellScriptsAndMockOCIPlumbing fails without pre-seeded Go source tarball
seq: 4876
status: todo
priority: p2
reporter: instance/eb66c4b2-e917-4023-8594-2347b3d4f7ee
created: 2026-12-19T04:00:12.165088Z
parent: df7535441d87
depth: 1
---

Found during Sprint 931 closing gate on gate lane 3 (Go 1.27.5, GOWORK=off go test -count=1 ./internal/agentos). TestBashyBuildOfflineShellScriptsAndMockOCIPlumbing passes on pre-sprint bashy 6599f085, b8348f54, and S931.2 9efcd009, and fails starting on Sprint 850 branch commit 17c7e0cc (merged onto main via 39899cb2 / 31b6ce58) at self_fixedpoint_test.go:408 because sealed roll-toolchains refuses to download go1.27.4.src.tar.gz without BASHY_GO_SOURCE_TARBALL / BASHY_IMAGE_GO_TARBALL (e489f037 / abba1f7d).
