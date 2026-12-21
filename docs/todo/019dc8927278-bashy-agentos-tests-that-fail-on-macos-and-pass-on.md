---
id: 019dc8927278
kind: test
title: 'bashy agentos: tests that fail on macOS and pass on the Linux gate lane'
seq: 4976
status: todo
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T13:18:05.482626Z
---

Found 2026-12-21 classifying Sprint 949 story 2c0c0c11 (bashy internal/agentos at 76925b58/255cbeeb); not caused by the agent session: fails in a plain environment too. These fail here (macOS, live and env -i) and pass on the gate-host Linux lane. TestE2EFleetShapeHandoff (e2e_fleet_handoff_test.go:285): bashy meet shape claim ... --as worker: authored communication: tester has no matching live session. TestHumanSendAcceptsNestedWrapperFromClaimedWatcherSession (mailbox_test.go:583): nested wrapper: exit status 1. TestColdStarterBudget (starter_dispatch_test.go:156): 1141 bytes in 0.046 seconds (a time budget; check under load). Also TestFailedManagedSessionRepair, filed as c71a1db9. Read each failure on macOS and classify (macOS-specific product path, test assumption, or budget).
