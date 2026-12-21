---
id: 4fb11a04002a
kind: bug
title: bashy mod sync execs a bare 'go' from PATH and cannot reach nested modules outside go.work, so a pin move cannot be done with bashy alone
seq: 4956
status: todo
priority: p0
labels:
    - mod
reporter: claude-opus5.5
created: 2026-12-21T10:17:50.378651Z
---

Seen 2026-12-21 on the new dev machine during Sprint 948's yoke pin move (umbrella 17693e37).
1. In outpost, ycode and bashy, 'bashy mod sync' failed: 'go get github.com/qiangli/yoke@<sha>: exec: "go": executable file not found in $PATH'. On a bashy-only host, Go exists only as 'bashy go' (the bashy-provisioned toolchain). The verb reaches for a bare external tool instead of its own toolchain. Unblock used, which is not the fix and which the bashy-only rule says not to do: put the toolchain from 'bashy go env GOROOT' first on PATH for the one command.
2. In bashy's nested modules optional/ and yoke/, 'bashy mod sync' exits 2: '. is not a module of <umbrella>/go.work'. Those modules carry yoke pins of their own, so every yoke move has to edit them some other way. Done here as a version swap plus 'GOWORK=off bashy go mod tidy', the same change as the previous bump.
3. '--only yoke' matches only the root module path; yoke's nested modules (pkg/core, pkg/llmgw, external/go-billy, ...) stay stale, so a plain 'mod sync' was needed.
Expected: 'bashy mod sync' uses the same Go toolchain as 'bashy go', reaches a module given by directory even when go.work does not list it (or says the next command to run), and '--only NAME' covers that sibling's nested modules. Test: a sync on a PATH with no go, and a nested module outside go.work.
