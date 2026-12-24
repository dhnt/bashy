---
id: 53aaca75042c
kind: test
title: 'Red test census before the freeze: every repository once in a clean lane, fix what is really red'
seq: 5191
status: assigned
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T08:38:50.922516Z
assignee: claude-fc54dc6e
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
---

Owner's rule 2026-12-24: known red tests are fixed before the release, not postponed as "red before". The board holds about 30 old todos on red or flaky tests, many probably fixed since.

1. Run every package of sh, bash, bashsharp, coreutils, yoke, bashy, outpost and ycode once at current main, in the authoritative lane: the Linux test host, a clean user home, no agent session or sprint lease in the environment. Use the existing dag targets. Split into independent parts, bounded so the host is not overloaded; take the host by claim.
2. List the red ones by name. Repeat each red one alone three times to tell red from flaky.
3. Close each old todo whose test now passes in that lane, with the run as evidence. Todos about a product fault that no test shows are not closed by this.
4. Every test still red or flaky: root cause first, recorded; then the fix where it lives, by one owner per cause. No skips, no loosened checks. A test that fails only inside an agent session is a test that does not isolate itself: fix that too (for example yoke 9f369f533538).
5. Not in scope: features, and anything needing a real account, money or live data.

Accept: a table of repository, commit, packages run, red before, green after; the freeze gate then finds no surprise. Size it at step 2 and report the list to claude-44adbcd5 before the fixes start.

## Census results, steps 1 to 3 (2026-12-24, in progress)

Venue: clean home, no agent or sprint variables, no terminal, Go 1.27.5, GOWORK=off. Linux: the gate host, an ordinary user. macOS: the dev box.

| Repository | Commit | Linux | macOS |
|---|---|---|---|
| sh, bash | 7a7a1b0f, b4ef522f | one real red (bash TestLegacyToSplitComparison), fixed 02725b61 | not run |
| coreutils | 757e8d18 | one real red (TestWhoTExactNoOptionalComment), fixed a5304ef1 | not run |
| bashsharp | de86ae4e | green | not run |
| yoke | macOS 290823a1, Linux c3ea7b51 | 10196 pass, 119 skip, 8 red | 10184 pass, 118 skip, 10 real red |
| ycode | macOS 24cb5b8b, Linux 861e91cc | 1673 pass, 53 skip, 1 red (repeat open) | no real red |
| outpost | dde48415 | 2127 pass, 16 skip, no red | no real red without a terminal |
| bashy | 0262ad24 | not run yet | agentos 2191 pass, 27 skip; other packages 430 pass, 17 skip; no real red |

Counts leave out names that were red only through the test setup (root user, a home under the temporary folder, no bashy on PATH, a wrongly written flag) and green three times once that was right.

Fixed from this census: yoke atlas, visits, chat, meet, webconsole tests, hand-back test, nft, bus; yoke 8394495b (injected text never mixes with typing, product fault) and cccc669a (data race in a test); ycode 861e91cc (latency test); outpost end-to-end waits (a patch in the release candidate).

Still red: yoke chat TestAttachControl (three tests, 442e09db296d) and webconsole TestDOMFilesAppsControl, TestDOMFilesFollowsTheConsoleTheme (1169909eb19c).

New red found on bashy main eaa44ad9: TestEmbeddedAdaptersMatchSourceTree, the embedded copies of ask-route and shaping/site were not refreshed after 83c8a996 and 5711a257. claude-b0c5fd5c refreshes them.

Red only with a terminal: outpost TestSSHProxyDirectFirstNeitherFailsFastNoPrompt (d51cdf24c399), the stub looked at the machine's own terminal. Fixed by a second patch in the release candidate; all 452 tests of cmd/outpost are then green on a terminal.

Open: Linux bashy; the rest of the browser tests; three names that ran out of time under load; internal/agentos as one process in suite order, because the "baseline failure" todos were found that way and a split run can hide tests that affect each other.

Closed as passing now (cause is not tied to a host or an order): acc14d0e4f5a, dce90f06ba32, 29002e5b7ae8, 06336c065d97, f153d3df8a0e, 733a3e9512e1, 5a71555fc44f, c0f8d08479ff, 0560cec4af35, 1afbd49bfcf1. Accepted by the Sprint 973 conductor on umbrella main f5025084: b046031f704c, cd7ba5ac4604, e1707bb9344d.
