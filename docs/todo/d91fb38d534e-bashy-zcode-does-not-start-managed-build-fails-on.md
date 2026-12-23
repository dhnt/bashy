---
id: d91fb38d534e
kind: bug
title: 'bashy zcode does not start: managed build fails on missing vitest, and the self-repair then fails too'
seq: 5124
status: done
priority: p1
labels:
    - zcode
    - self-heal
created: 2026-12-23T21:46:14.501873Z
assignee: claude-opus5.6
closed: 2026-12-23T22:31:52.14632Z
---

Done 2026-12-23. yoke ac800ad8 (build without upstream's test files; probe under the delegate guard), bashy 0f5d7d35 and 1408e29e (fix picks only a fixer that delegate admits). Clean install from an empty cache reached the prompt; on the owner's machine the existing install repaired itself and reached the prompt with GLM-5.4, /exit returned 0. That machine also had no GLM key; the missing-key behaviour is 69302e69.

Reported by the owner, 2026-12-23. Running "bashy zcode" ended with no session. Two separate failures:

1. INSTALL. The managed install a4b4445141eb stops in "ZCode build apps/zcode-cli/packages/bootstrap tsc: exit status 2". Every reported error is TS2307, cannot find module 'vitest', in *.test.ts files (13 files, for example src/active-transcript/contract.test.ts). Code: yoke/pkg/agentlaunch/zcode_closure.go and managed.go.
2. SELF-REPAIR. chat asked for "bashy fix --session zcode-glm-5-4", which chose opencode-free, and that stopped with "delegate: no subscription login check for opencode". So the repair picked a fixer that its own guard always refuses, and did not try another. Code: yoke/pkg/chat/delegate_guard.go, yoke/pkg/chat/fix_session.go, bashy/internal/agentos/fix.go. Possibly related: 6a136ad1a0ea.

Find and record the root cause of each before any fix: why it worked before and what changed (the install, a pin, the locked archives, the environment).

Acceptance:
- A clean managed install of zcode builds, and "bashy zcode" reaches its prompt. A test covers the build failing on test-only files.
- "bashy fix" never picks a fixer its guard will refuse; if one cannot run it tries the next eligible one, and if none can, the error names the command that fixes it. A test covers each case. The guard itself is not weakened.
- Seen but separate: the telemetry line printed five times and the repeated "missing subscription plan limit metadata" warnings. File as a todo if not already filed; do not fix here.
