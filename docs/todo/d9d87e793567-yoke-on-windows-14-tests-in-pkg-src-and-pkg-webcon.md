---
id: d9d87e793567
kind: bug
title: 'yoke on Windows: 14 tests in pkg/src and pkg/webconsole fail on main'
seq: 1798146007
status: todo
priority: p1
labels:
    - windows
    - test
reporter: claude-7249fcad
created: 2026-12-24T23:50:46.075669Z
---

Seen on yoke 1a4390bb, full packages, test programs cross-compiled and run on the Windows host. Same list with and without a pending change. Reasons read from the output, root causes not established.

pkg/src: TestFetchStackPinsTheCommitCarryingTheRelease and TestFetchBashySiblingIsUnchangedByTheStack (a file:// address with a drive path: 'invalid port'); TestUpstreamTierCompatibility (backslashes in a written path: invalid escape); TestFetchFromSeedBranchPRUpgrade, TestM2MergeRefusesFailingTest, TestPRTestRunsGoGate, TestVerifiedFastUndo (the recorded gate or test fails).

pkg/webconsole: TestLookStoreWritesExactAtomicDocument and TestTicketSecretIsNeverWrittenToDisk (expect file mode 0600); TestProbeAppIsExecutableStdoutOnlyAndStrictlyBounded and TestProbeAppTimeoutIsBounded (stand-in program without .exe); TestNeighborhoodCarriesPeerIDForDesktop and TestNeighborhoodMergesMeshAndMDNS (stand-in agent missing); TestIncidentCaptureBrokenAPI (other error text).

Not a defect: TestVoiceTranscribe fails only because a cross-compiled test looks for its data at the build machine's path. That accounts for one more name in the raw list. First check: is a Windows ACL in place where the mode tests expect 0600.
