---
id: 82a44b0cca2c
kind: bug
title: agentos TestToolShortcutE2E times out waiting for chat steer in the fake CLI test
seq: 4476
status: done
created: 2026-12-15T14:05:32.043874Z
closed: 2026-12-24T15:59:53.829925Z
---

Found during Sprint 879 on the dev host. go test -short ./bashy/internal/agentos -run '^TestToolShortcutE2E$' exited 1 after 94s. At toolshortcut_e2e_test.go:512 the codex PING steer was reported queued and the command failed to finish within 15s. The fixture used the existing bin/bashy executable. Check fixture timing and binary identity before attributing to product code.
