---
id: 2c0c0c118a39
kind: test
title: bashy internal/agentos suite is not hermetic inside a live agent session (64 failures)
seq: 4953
status: done
priority: p1
labels:
    - bashy
created: 2026-12-21T09:57:11.356252Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T13:40:51.575736Z
closed_by: claude-opus5.5
---

Dev box, inside a Claude Code session with BASHY_AGENT and BASHY_SESSION_CLAIM set: GOWORK=off go test ./internal/agentos fails 64 tests, the same 64 on clean bashy f2e1c951 and with the 8a10e79f change (comparison by test name). Sample: TestAgentIdentityGateRefusesDetachedVendorSession says 'vendor session id accepted without a harness ancestor': the test sees the real harness ancestor and agent env. Other groups: inbox/unread-hint, confirm/approval, autopilot, sprint drive, genie notices, catalogue tests (TestAllListedCommandsAreSupported, TestVerbSynopsisCoversEveryVerb). Classify each group by name (venue vs product vs test); for venue, make the tests clear the agent-session env and ancestry they depend on, so the suite gives the same verdict from an agent session as from a plain shell. Agents run this suite, so this is the normal venue. Includes the agent-identity judge per the sprint rules, since the identity gate is front-door.

## Root cause and fix, 2026-12-21

This was a test-isolation defect; the product's identity behaviour is unchanged. Two kinds of state leaked from one test to the next inside the agentos test binary. (1) The first test to dispatch through the front door ran the identity gate, whose `bus.StampAdHocIdentity` walks the real process tree. Inside an agent session it found the vendor CLI above `go test` and stored it with `principal.RecordHarness`, a process-wide value that nothing reset, so every later test resolved its caller as that agent ("claude is an agent and no delegation covers approval ..."). (2) The gate tests' helper `nativeSession` simulates a vendor session; the gate recorded "unattributed" the same way and the helper's cleanup did not reset it. That leak also happens in a plain shell, which is why the confirm/approval tests failed on the plain gate lane too. Proof: TestConfirmApprovalLifecycle passes alone, and fails right after the gate test even with every CLAUDE_* variable removed. Fix: yoke `bus.ParentProcess`, the parent lookup both ancestry walks use; its default is the real lookup, so production behaviour is identical. It is a Go package variable: only code linked into a binary can set it, there is no environment switch or flag, and only bashy's agentos test binary sets it (to "no parent", which is what a plain shell sees above `go test`). bashy's TestMain also clears any recorded harness and the rest of the session variables, and `nativeSession` resets the recorded harness on cleanup.

Failures by cause (names from the live session, the gate lane's plain and simulated-session runs, and the story):

| Cause | Tests | Todo |
|---|---|---|
| identity leak (this story, fixed) | TestAgentIdentityGateRefusesDetachedVendorSession, TestApproveSrcRefusesAnAgentsAllow, TestAutopilotNestedResume, TestAutopilotOverrideOnce, TestConfirmApprovalDenyStaysRefused, TestConfirmApprovalIsScopedToSessionAndArgv, TestConfirmApprovalLifecycle, TestConfirmHarnessLoop, TestConfirmResumeAnswers, TestGatewayAgentRendezvous, TestGuardDecisionRecordOverride, TestSuperviseFindingSandbox, TestTriageDutyProposesDispatchWhenAutoOff, TestTriageTick | this story |
| verb `directory` without a synopsis | TestAllListedCommandsAreSupported, TestVerbSynopsisCoversEveryVerb | 29002e5b |
| genie notices and genie e2e | TestGenieMCPNotice, TestGenieLocalCommandNotice, TestGenieTodayRealLane, TestGenieVisitIdea | f153d3df |
| socket path over the macOS limit | TestFailedManagedSessionRepair | c71a1db9 |
| sprint help snapshot | TestSkillHelpClassicSnapshots | dce90f06 |
| sprint drive counts a repo twice | the six TestSprintDrive* tests | b046031f |
| old feedback expectations | TestFrontDoorPanicFeedback, TestChatLauncherPreservesVendorStatus (likely also TestShapingMVPE2E, TestSiteIssueIntakeAndReply) | 733a3e95 |
| fixtures vs catalog and generated files | TestFleetExamplesHeadersAndSecretsGuard, TestZcodeGLMRoutingAndCredentialProjection, TestEmbeddedAdaptersMatchSourceTree, TestCommonOptionsVocabularyReport | 06336c06 |
| macOS only | TestE2EFleetShapeHandoff, TestHumanSendAcceptsNestedWrapperFromClaimedWatcherSession, TestColdStarterBudget | 019dc892 |
| Linux gate lane only | TestRemoteInstallFake* (3), TestBashyBuildOfflineShellScriptsAndMockOCIPlumbing, TestDagMdReleaseTargets, TestEmbeddedGoFenceSkills, TestShapeConsoleOwnerUndo, TestShapeWishPreferredWorker | 4681a448 |
| e2e, every venue | TestSelfShapingE2E, TestTodayAcceptance, TestToolShortcutE2E | 44a7a612 |
| venue, not a defect | TestSrcPinsMatchLinkedModules (needs GOWORK=off; passes with it) | none |
