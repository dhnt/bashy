---
id: 4681a4486235
kind: test
title: 'bashy agentos: tests that fail on the gate-host Linux lane and pass on macOS'
seq: 4977
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T13:18:05.806747Z
closed: 2026-12-24T15:59:45.058804Z
---

Found 2026-12-21 classifying Sprint 949 story 2c0c0c11; not session-caused (they fail in the lane's plain and simulated-session runs alike, and pass here on macOS with and without the session). Tests: TestRemoteInstallFakePreservesUserPathBinary, TestRemoteInstallFakeViaPathHost, TestRemoteInstallFake_FreshIdempotentAndUpgrade, TestBashyBuildOfflineShellScriptsAndMockOCIPlumbing, TestDagMdReleaseTargets, TestEmbeddedGoFenceSkills, TestShapeConsoleOwnerUndo, TestShapeWishPreferredWorker. The lane runs as root under WSL2 with no TTY, GOWORK=off, a standalone bashy clone at 76925b58. Read the errors on the lane (they were not captured by name) and classify venue vs product.
