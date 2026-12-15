---
id: cc5c479bd122
kind: test
title: agentos short suite on the dev host has baseline failures and exceeds ten minutes
seq: 4477
status: todo
created: 2026-12-15T14:05:47.38711Z
---

Sprint 879 discovery. go test -short ./bashy/internal/agentos timed out after 10m. These 18 failed both in the suite and in a focused rerun with a Go source overlay restoring bashy 3c16c0ce and yoke a91d0196: TestApproveSrcRefusesAnAgentsAllow, TestAutopilotOverrideOnce, TestAutopilotNestedResume, TestClassSectionsTaxonomy, TestConfirmResumeAnswers, TestConfirmHarnessLoop, TestConfirmApprovalLifecycle, TestConfirmApprovalDenyStaysRefused, TestConfirmApprovalIsScopedToSessionAndArgv, TestGuardDecisionRecordOverride, TestSelfShapingE2E, TestChatLauncherPreservesVendorStatus, TestFleetExamplesHeadersAndSecretsGuard, TestFailedManagedSessionRepair, TestMCPCircleStoreDefaultProfileAndSchemas, TestSkillHelpClassicSnapshots, TestSkillHelpMCP, TestSrcPinsMatchLinkedModules. Several approval fixtures inherit the agent identity. Check test isolation, taxonomy and snapshot drift, and pin checks in the appropriate lane. Related #4372. TestTodayAcceptance also saw go1.27.5 vs go1.27.4 during a nested build, then passed in the focused rerun. Separate CLI timeout tracked in 82a44b0c. Excludes four standalone builds awaiting the planned yoke pin bump.
