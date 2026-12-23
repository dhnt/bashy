---
id: c71a1db9db41
kind: test
title: 'bashy agentos: TestFailedManagedSessionRepair builds a control socket path over the macOS unix socket limit'
seq: 4971
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T12:48:50.960705Z
closed: 2026-12-23T21:58:07.375173Z
---

Fixed on current code, closed 2026-12-23. Passes by name on macOS (owner-no and owner-yes) at bashy a14e0bb2; the full suite was green on the Linux gate host at 0f02a330.

## Original

Found 2026-12-21 classifying 2c0c0c11 on macOS: managed_repair_test.go:177: exit control socket path <TMPDIR>/TestFailedManagedSessionRepairowner-no.../001/ctl/<id>.sock is 123 bytes, over the 103-byte unix socket limit; set BASHY_HOME to a shorter directory. macOS TMPDIR (/var/folders/...) makes t.TempDir() long. It also failed in the gate-host Linux plain run (cause there not yet read). Expected: the test uses a short base (as runAgentOSTests does with /tmp/bashy-agentos-*) for its socket directory.

2026-12-22 (Sprint 957): still fails at bashy eff40172. With TMPDIR=/tmp/rt (short base) and the BASHY_* session variables removed, the socket-length error is gone and a second failure shows: managed_repair_test.go:180 missing handoff (the chat output names 'chat: codex — governed + steerable (id codex-...)' but not the expected handoff line). So the short-path fix alone will not turn it green; the missing-handoff assertion needs its own cause.
