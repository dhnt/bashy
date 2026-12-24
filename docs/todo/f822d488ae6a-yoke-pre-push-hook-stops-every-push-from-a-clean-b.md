---
id: f822d488ae6a
kind: bug
title: 'yoke pre-push hook stops every push from a clean base: fmtcheck lists 30 files and crossvet needs the fork submodules'
seq: 5134
status: todo
priority: p1
labels:
    - yoke
    - release
reporter: zcode-glm-5.4
created: 2026-12-23T23:16:36.613079Z
---

At yoke ac800ad8 (2026-12-23) scripts/hooks/pre-push fails on a clean base, so a clone with the hook installed cannot push at all. It stops every yoke push.

1. scripts/fmtcheck.sh lists 30 files that gofmt changes under the go1.27.5 that yoke go.mod names as its toolchain. 24 are under external/go-git. The other 6: pkg/agentpty/hold.go, pkg/bus/identity.go, pkg/chat/chat.go, pkg/prune/rods/rods.go, pkg/weave/gateway_drain.go, pkg/weave/weave_impl.go. fmtcheck reports and never rewrites on purpose. Wanted: the hook checks only the files a push changes against origin/main, so a base nobody reformatted does not block an unrelated story. Reformatting the 30 is a commit of its own and a human decision.

2. scripts/crossvet.sh fails when external/ollama/src and external/podman/src are not initialized, because pkg/ollm and pkg/oci import them. A sprint clone from bashy sprint workspace has no submodules. Wanted: the failure says how to hydrate them, in this clone: git submodule update --init external/ollama/src external/podman/src.

Found in Sprint 968, story d1811b8bfcde, while pushing a story branch. That branch went out with the hook bypassed after gofmt and a windows, linux and darwin vet (with and without verifydom) were run by hand on the two packages the story changes, pkg/webconsole and pkg/board.
