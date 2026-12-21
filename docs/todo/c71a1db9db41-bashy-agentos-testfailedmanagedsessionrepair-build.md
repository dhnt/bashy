---
id: c71a1db9db41
kind: test
title: 'bashy agentos: TestFailedManagedSessionRepair builds a control socket path over the macOS unix socket limit'
seq: 4971
status: todo
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T12:48:50.960705Z
---

Found 2026-12-21 classifying 2c0c0c11 on macOS: managed_repair_test.go:177: exit control socket path <TMPDIR>/TestFailedManagedSessionRepairowner-no.../001/ctl/<id>.sock is 123 bytes, over the 103-byte unix socket limit; set BASHY_HOME to a shorter directory. macOS TMPDIR (/var/folders/...) makes t.TempDir() long. It also failed in the gate-host Linux plain run (cause there not yet read). Expected: the test uses a short base (as runAgentOSTests does with /tmp/bashy-agentos-*) for its socket directory.
