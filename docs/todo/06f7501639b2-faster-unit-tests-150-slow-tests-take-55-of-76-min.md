---
id: 06f7501639b2
kind: feature
title: 'Faster unit tests: 150 slow tests take 55 of 76 minutes; make them fast instead of running the full suite more often'
seq: 1798146049
status: wontfix
priority: p1
created: 2026-12-25T11:04:03.673062Z
sprint: 984
sprint_id: 26b3c153-cfd9-5bee-a86e-a29506091dac
sprint_title: 'Test survey and examples repo: fewer, faster tests; examples in their own repository'
closed: 2026-12-28T12:02:02.748574Z
---

Owner, 2026-12-25: no full run after each batch of merges; we should have faster unit tests. Works toward f3847423b8da (build and test each binary in under 5 minutes).

Measured once on the Linux lane at rc.60, time per top-level test added up (not wall time):
- yoke: 10241 tests, 23 min; 39 of 5 s or more take 9 min
- bashy: 2586 tests, 40 min; 68 of 5 s or more take 36 min (internal/agentos and cmd/bashy first)
- ycode: 1675 tests, 11 min; 39 of 5 s or more take 9 min (pkg/ycodecli, pkg/ycode)
- coreutils: 4067 tests, 2 min; 4 of 5 s or more take 1 min

Wanted: the slow tests give the same proof faster. Look first at why each is slow. Seen so far: several build a helper tool from source inside the test, some of these from an empty home. A shared prebuilt helper is one option. What truly needs a build, a terminal or a long wait is an end-to-end check and goes to that suite; no check is dropped.
Also: such a test must work on unpublished code (it now asks the public module server), and ycode TestRestoredBindingDispatchesDeclaredActionsOnIt must say it timed out instead of 'a turn is running'.
Acceptance: the same behaviours are still checked, by name; unit tests of each module finish in under 5 minutes of wall time on the lane.

Owner, 2026-12-25: "we need units to catch simple errors like the above". So first, two unit tests that finish in seconds: (1) every helper module Bashy builds on demand resolves its pinned modules through the configured module source, private or public, without building it; a missing or unreachable pin is named; (2) a ycode turn that has not settled in time reports a timeout, checked with a fake clock or a fake provider that never answers, not by waiting.

## Checked again, 2026-12-26 (after Sprints 987 and 990 moved the examples and the optional tools)

Still needed. What changed:
- `examples/` is its own repository (dhnt/examples), and `optional/` is gone: its tools are now under `bundled/`, `yoke/`, `custom/` and `toolchain/`. The bashy numbers above are from before the move; measure again on the lane before starting.
- The slow part stayed in bashy. `internal/agentos` on the Mac at the release candidate: 2227 tests, 25 summed minutes, 55 tests over 5 s take 21 of them. Slowest: TestSprintDriveThreeStoriesStallReworkResumeAndMetrics (108 s), TestPromotionStatusLineUnconfigured (107 s), TestTodayAcceptance (87 s).
- Tests with a short real-time limit fail on a busy machine and pass alone: TestOptionalExtGroupSIGKILLKillsStub (234bf3e31913), TestOptionalExtPTYPromptReadsLine, TestInstallProbeTimeoutRegression, TestLocalUnreadHintOldCursorStaysBounded, TestSelfInstallWakeup. They belong to this story: wait for the event, not for the clock.
- Done already: the ycode turn that reported a timeout as complete was fixed in Sprint 986 (19c71312e4ea). Only the fast check for it, with a fake clock, may still be missing; look first.
- One more fast check is wanted next to (1): `go list -mod=readonly -m all` for the bashy root. A move of tools broke it on 2026-12-26 and only the release check saw it.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Owner, 2026-12-28: not for now. One part is in main (bashy 80bc20bfb): the unconfigured status line test no longer uses the network, 78.5 s to 0.01 s. The larger change is not merged: on unmodified code five of its tests failed on a busy machine, and one planted signal fault was not caught. The work is saved.
