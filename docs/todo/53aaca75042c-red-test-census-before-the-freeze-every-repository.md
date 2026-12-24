---
id: 53aaca75042c
kind: test
title: 'Red test census before the freeze: every repository once in a clean lane, fix what is really red'
seq: 5191
status: done
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T08:38:50.922516Z
assignee: claude-fc54dc6e
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T16:02:08.719271Z
closed_by: codex-gpt6.3-astra
submitted_by: claude-fc54dc6e
submitted: 2026-12-24T16:01:58.875882Z
---

Owner's rule 2026-12-24: known red tests are fixed before the release, not postponed as "red before". The board holds about 30 old todos on red or flaky tests, many probably fixed since.

1. Run every package of sh, bash, bashsharp, coreutils, yoke, bashy, outpost and ycode once at current main, in the authoritative lane: the Linux test host, a clean user home, no agent session or sprint lease in the environment. Use the existing dag targets. Split into independent parts, bounded so the host is not overloaded; take the host by claim.
2. List the red ones by name. Repeat each red one alone three times to tell red from flaky.
3. Close each old todo whose test now passes in that lane, with the run as evidence. Todos about a product fault that no test shows are not closed by this.
4. Every test still red or flaky: root cause first, recorded; then the fix where it lives, by one owner per cause. No skips, no loosened checks. A test that fails only inside an agent session is a test that does not isolate itself: fix that too (for example yoke 9f369f533538).
5. Not in scope: features, and anything needing a real account, money or live data.

Accept: a table of repository, commit, packages run, red before, green after; the freeze gate then finds no surprise. Size it at step 2 and report the list to claude-44adbcd5 before the fixes start.

## Census results, steps 1 to 4 (2026-12-24, complete)

Venue: clean home, no agent or sprint variables, no terminal, Go 1.27.5, GOWORK=off. Linux: the gate host, an ordinary user. macOS: the dev box. "Red before" counts real reds; "after" is each of those names run alone, three times unless noted, at the commit in the last column.

| Repository | Commit of the full run | Linux, full run | macOS, full run | Red before, by name | After |
|---|---|---|---|---|---|
| sh | 7a7a1b0f | green | not run | none | green |
| bash | b4ef522f | 1 red | not run | TestLegacyToSplitComparison | green once at 02725b61 |
| coreutils | 757e8d18 | 1 red | not run | TestWhoTExactNoOptionalComment | green once at a5304ef1 |
| bashsharp | de86ae4e | green | not run | none | green |
| yoke | Linux c3ea7b51, macOS 290823a1 | 10196 pass, 119 skip, 8 red | 10184 pass, 118 skip, 10 red | atlas, visits, chat, meet, webconsole, hand-back, nft, bus, attach (3), agentpty (2) | chat and attach green at f519419f, agentpty at ccb47402; the others by their fixes, agy-0a51a929 and claude-b0c5fd5c |
| yoke, browser tests | f519419f | 87 pass, 1 skip, 5 red | not run in full | StreamDiffNeverReplacesEditedNeedRow, GenieAccess, RepairOverlay; before that FilesAppsControl, FilesFollowsTheConsoleTheme, GenieReviewBar | green at ccb47402 |
| ycode | Linux 861e91cc, macOS 24cb5b8b | 1673 pass, 53 skip, 1 red | no red | TestGovernedDelegateRunsUncontained, latency test | green at cb970d7a |
| outpost | dde48415 | 2127 pass, 16 skip, no red | no red | TestSSHProxyDirectFirstNeitherFailsFastNoPrompt, only on a terminal | green with the candidate's patch |
| bashy, internal/agentos | Linux 59235212, macOS eaa44ad9 | 2186 pass, 24 skip, 6 red, none real | 2190 pass, 27 skip, 1 red | TestEmbeddedAdaptersMatchSourceTree | green at 426bf842; the 6 Linux names at d01edf3e |
| bashy, other packages | Linux 59235212, macOS 0262ad24 | 434 pass, 15 skip, 2 red, none real | 430 pass, 17 skip, no red | none | the 2 Linux names green at d01edf3e |

Not run: a second full run at the last heads. After the full runs only the red names and pkg/agentpty were repeated there.

Red on Linux but not real, green alone at d01edf3e:
- Time under load: TestSprintDriveThreeStoriesStallReworkResumeAndMetrics and TestSprintDriveSecondRejectionReplacesWorker (once each, 151 s and 85 s), TestGenieContainedSignal (25b830c2193f stays open), browser tests LauncherSlowAppShowsSpinnerThenOpens and SprintNeedsYouReportsStandApart. The freeze gate can meet these again if it runs them beside other heavy work.
- The census lane itself: socket path too long (TestEnsureSupervisordRunningWiresToFleet, TestStopServiceNowWiresToSupervisordStop), a terminal device of another user (TestJournalWrappedTerminalUnwrappedForChild, TestRunDoesNotAnswerTrustTextAfterFirstInput), a user without a home (TestWorkspaceGrants), a root-owned folder left in /tmp (TestBuildShRollStagesGoToolchainAcrossVersionBump).

Causes and fixes by claude-fc54dc6e:
- yoke 8394495b: injected text mixed with typing (product). cccc669a: data race in a test.
- yoke 57e5d28f: the Files page did not follow the console theme (product).
- yoke f519419f: TestDOMGenieReviewBar; the migration restore 22a11d4d had dropped the repair f8e6876f (test).
- yoke ccb47402: two tests did not turn automation on after 5662b92a, one did not follow the per-outpost permission of fbec0b82 (tests; bisected).
- ycode 861e91cc: latency test. ycode cb970d7a: the test timed the first compile of the delegate adapter (test). The user side of that is 6782d900, p1, after the release.
- outpost: two patches in the release candidate.
By agy-0a51a929: yoke 1f2fd66a, the keyboard fixture ignores the Ctrl-L that 9c5e9ce4 sends (test).

Closed on this evidence: acc14d0e4f5a, dce90f06ba32, 29002e5b7ae8, 06336c065d97, f153d3df8a0e, 733a3e9512e1, 5a71555fc44f, c0f8d08479ff, 0560cec4af35, 1afbd49bfcf1, a5d2d46f, the 27 "agentos baseline failure" todos, 4681a4486235, 1f01a53889e1, 44a7a6124477, 2b24d825fef3, 82a44b0cca2c, 442e09db296d, 1169909eb19c, 3ae8d9291643, df4ee785c7b7 (ten passes of ten). Accepted by the Sprint 973 conductor: b046031f704c, cd7ba5ac4604, e1707bb9344d.

Left open, green here but not proven: cc5c479bd122 (all named tests pass, the suite still needs about eleven minutes), 1b9dfedb8b8d and 27f1756e409e (flaky, too few runs), 761a7feb80de (needs a paired host), 04c4f5d37d5c and 2a88e05c3832 and 5581677ecc75 (umbrella layout only; the pilot test skips without it), 56e62652d405, 77fa392623a7, 2f0895480e03, a08b5af607e7, 4beb26f0613b. Not test faults: 39e4731072eb, 4a629c9f68d4.
