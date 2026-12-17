---
id: 8e332083835a
kind: bug
title: bashy mod sync does not reach bashy's nested modules that go.work does not list (yoke, optional, custom, toolchain, tools)
seq: 4724
status: todo
priority: p2
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T00:27:09.693357Z
---

Seen 2026-12-16 during four pin bumps. bashy's nested modules bashy/yoke, optional, custom, toolchain, tools/verifyhost, tools/releaseeligibility and examples/local-knowledge/kb-ui each have a go.mod that pins yoke, coreutils, ycode or outpost, and none is listed in the workspace file. mod drift does not report them and mod sync does not move them, so each bump was finished by hand with a text replace, then go mod tidy and a build per module. bashy's source pin record in internal/agentos/src_mount.go is also edited by hand. Smallest fix to consider: let sync take the nested go.mod files of the module it is syncing (found by walking its repository) and apply the same version moves, and print the pin record line that must change. Acceptance: a test with a consumer that has a nested unlisted module pinning the same sibling; one sync moves both.
