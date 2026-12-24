---
id: 9f369f533538
kind: test
title: yoke pkg/weave (25) and pkg/webconsole (18) tests fail on the dev box at 92169e05, before any Sprint 938 change
seq: 4918
status: done
priority: p2
labels:
    - test
created: 2026-12-19T21:50:20.574293Z
closed: 2026-12-24T09:24:01.470435Z
---

Seen 2026-12-19 by Sprint 938 (manager pool-3ca2utjm2x5uijg4) running the full packages on the dev box from inside a live agent session: these tests fail identically at yoke 92169e05 (the starting revision, unmodified) and at the sprint's candidate, so the sprint did not cause them. Venue: dev box, inside an agent session (BASHY_AGENT and a sprint lease in the environment). Not investigated (outside the sprint's scope); first lead: some read host state, e.g. 'unattended shaping is off on this host', and several sprint end/close tests touch shared checkouts. Reproduce in the authoritative lane before blaming the code.

pkg/webconsole:
- TestAppTidySupportWindow
- TestDashboardControlsOwner
- TestRepairAutoOffStopsRunningRepair
- TestRepairDecisionLog
- TestRepairFailingTheContractIsAFailedAttempt
- TestRepairHostBoundWins
- TestRepairLimitResolution
- TestRepairMaxAttemptsHostDefault
- TestRepairMaxAttemptsUnlimited
- TestRepairOverride
- TestRepairPipeline
- TestRepairSerialRebaseOnNewBase
- TestRepairSerialSecondWaitsAndHeals
- TestRepairWallTimeBound
- TestRepairWithContractUnderAuto
- TestRepairWithContractWaitsForTheOwner
- TestShapeSubmitOperatorCanSelectStory
- TestWebconsoleOutOfScopeWishQueuesOnOwnerAndCoOwnerDecides

pkg/weave:
- TestAttachedRefusalAndNewEpochReopenedClaimsPreserved
- TestConcurrentSprintCloseDirtyOwnership
- TestConcurrentSprintClosePinOwnership
- TestConcurrentSprintEndAfterStop
- TestConductorAcceptsItsOwnClaimWithoutTheDance
- TestResumeHandoffLaunchAndRollback
- TestSprintAcceptReclaimsStoryClaimLeaseWorkspaceAndGradeCheckout
- TestSprintEndReclaimsRemainingClaimsRetainedWorkspacesAndGradeDirs
- TestSprintEndRefusesOnRecordedCleanupFailure
- TestSprintEndRefusesUndisposedRunThenClosesAtZeroResidue
- TestSprintEndSharedCheckoutAttributesOtherActiveSprint
- TestSprintEndSharedCheckoutRefusesOwnedState
- TestSprintEndStillRefusesDirtItTouched
- TestSprintEndStillRefusesPinDriftItCaused
- TestSprintEndSuccessor
- TestSprintEndWarnsOnForeignDirtInASharedDirectory
- TestSprintEndWarnsOnForeignDirtItNeverTouched
- TestSprintEndWarnsOnPinDriftItNeverCaused
- TestSprintEndWithoutGateClosesLifecycleAsUnverified
- TestSprintManagerAcceptIsTheOnlyClosePath
- TestSprintStopAndEndStopManagedOwnerSession
- TestSprintSuppliedGateStillBlocksStopAndEnd
- TestUnpushedUniqueCommitsRefusedNeverDeleted
- TestWorkerStoryFinalizeIntegration
- TestWorkerStoryLaunchClaimsBeforeExecution
