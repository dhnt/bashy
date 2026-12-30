---
id: d535e7ccc76c
kind: task
title: creack/pty v2.0.1 no longer exists at its source; only Go's package server still has it
seq: 1798146289
status: todo
priority: p2
created: 2026-12-29T23:20:06.053836Z
---

Found 2026-12-29 while building the frozen rc.64 (bashy 3907c3b30ffd). github.com/creack/pty has no v2 tag any more; with GOPROXY=direct the build stops: unknown revision v2.0.1. proxy.golang.org still serves it and go.sum pins its content, so normal builds work. rc.63 has the same dependency. bashy's go.mod names both v1 and v2 of this package. Wanted: find who needs v2 (go mod why -m github.com/creack/pty/v2), move to v1 or another maintained package, and one build with GOPROXY=direct as the check. Not for rc.64.
