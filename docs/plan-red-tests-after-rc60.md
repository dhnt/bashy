# Plan: red tests found by the rc.60 comparison (Sprint 983)

Owner, 2026-12-24: these have to be fixed; file the stories in a new sprint. The
sprint waits in the backlog and starts with the next release plan. **Nobody starts
before the owner's go.**

The full Linux run of rc.60 had 8 failing tests. None comes from work done after rc.60.

| Test | Story | Kind |
|---|---|---|
| TestCensusCoversEveryPackage | a906fb64f16a, new | a missing entry; red in every run |
| TestPersistentOwnerRestartAndMemoryOwnerLoss, TestPersistentAliasCannotBypassOwnerHold | b6a19b538a68 | product, a short moment under load |
| TestRunDoesNotAnswerTrustTextAfterFirstInput | 4beb26f0613b | product hang known; today's message is new and may be the run's setup |
| TestGenieContainedSignal | 25b830c2193f | test: its time limit includes a slow first start |
| TestGuardedFixtureNormalRun, TestFixtureNormalExitKillsRemainingProcessGroup | 7f9754f5d62b, new | test: needs a terminal of its own |
| TestStewardDigestPostsOnceToPrivateChat | none | already fixed on bashy main (d26a2aff) |

Moved here from Sprint 982, not part of the 8: ace2c1fc5282 (17 dependency tests of
the standalone tools) and 6ae4fa360197 (a ycode terminal test under load).

Order: the two p1 stories first (4beb26f0613b, a worker that can hang for ever, and
ace2c1fc5282), then the rest. Fix the cause: no skip, no longer allow list, no longer
time limit without the reason.

Closed when the full Linux run has no failing test twice in a row, once under load,
and the 17 standalone tool tests pass. This is the same run the release needs
(c6da967508ac), so it is not done separately.
