---
id: 4fb11a04002a
kind: bug
title: bashy mod sync execs a bare 'go' from PATH and cannot reach nested modules outside go.work, so a pin move cannot be done with bashy alone
seq: 4956
status: done
priority: p0
labels:
    - mod
reporter: claude-opus5.5
created: 2026-12-21T10:17:50.378651Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T10:56:38.662893Z
closed_by: claude-opus5.5
---

Seen 2026-12-21 on the new dev machine during Sprint 948's yoke pin move (umbrella 17693e37).
1. In outpost, ycode and bashy, 'bashy mod sync' failed: 'go get github.com/qiangli/yoke@<sha>: exec: "go": executable file not found in $PATH'. On a bashy-only host, Go exists only as 'bashy go' (the bashy-provisioned toolchain). The verb reaches for a bare external tool instead of its own toolchain. Unblock used, which is not the fix and which the bashy-only rule says not to do: put the toolchain from 'bashy go env GOROOT' first on PATH for the one command.
2. In bashy's nested modules optional/ and yoke/, 'bashy mod sync' exits 2: '. is not a module of <umbrella>/go.work'. Those modules carry yoke pins of their own, so every yoke move has to edit them some other way. Done here as a version swap plus 'GOWORK=off bashy go mod tidy', the same change as the previous bump.
3. '--only yoke' matches only the root module path; yoke's nested modules (pkg/core, pkg/llmgw, external/go-billy, ...) stay stale, so a plain 'mod sync' was needed.
Expected: 'bashy mod sync' uses the same Go toolchain as 'bashy go', reaches a module given by directory even when go.work does not list it (or says the next command to run), and '--only NAME' covers that sibling's nested modules. Test: a sync on a PATH with no go, and a nested module outside go.work.

## Root cause, 2026-12-21

All three are in yoke `pkg/gomod`.

1. Bare go: `gocmd.go` `RunGo` runs `exec.CommandContext(ctx, "go", ...)`, the go on PATH. Its comment says `bashy go` provisions one, but nothing on this path does. The toolchain `bashy go` runs is `external/gotoolchain.Ensure` (`BASHY_GO_VERSION`, else `DefaultVersion`; binmgr cache; GOROOT pinned). `gomod` cannot import `gotoolchain`, which imports `gomod` (the proxy server).
2. Nested modules: `cmd.go` `modules(dir)` accepts only a module listed in go.work's `use` (or the root). bashy's `optional/` and `yoke/` are their own modules with yoke pins but are not in the umbrella `use` list, so `mod sync bashy/optional` exits 2.
3. `--only yoke`: `Sync` matches `--only` against the sibling's module path or its workspace name exactly, so `yoke` matches `github.com/qiangli/yoke` and not `yoke/pkg/core`, `yoke/external/go-billy` and the rest.

Fix (smallest, no new verb): (1) a `gomod.GoCommand` seam that `gotoolchain` sets at init to `Ensure` plus the environment `bashy go` builds; `RunGo` uses it when set, and is unchanged when a binary does not link the toolchain. (2) `mod drift|sync DIR` also take a module inside the workspace root that has a go.mod but is not in the `use` list; its sibling pins resolve against the workspace as usual. (3) `--only NAME` also matches NAME's nested modules (`NAME/...`).

## Merged, 2026-12-21

Accepted by the supervisor (gate host: vet ok; whole pkg/gomod and external/gotoolchain pass; the four named tests pass). Merged as yoke `13d2554a`.

Remaining, not part of this story: `bashy mod sync` moves go.mod and go.sum, but the yoke pin record in bashy `internal/agentos/src_mount.go` (the commit the source checkout is held at) is still edited by hand in every yoke pin move. The `TestSrcPinsMatchLinkedModules` test (run with GOWORK=off) catches a missed edit.
