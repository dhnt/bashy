---
id: f9bb296bf61f
kind: doc
title: 'Survey all tests: list what each one proves; find duplicates and unneeded ones'
seq: 1798146050
status: wontfix
priority: p1
created: 2026-12-25T11:09:30.550733Z
assignee: pool-6xco5cnt72iyfaix
sprint: 984
sprint_id: 26b3c153-cfd9-5bee-a86e-a29506091dac
sprint_title: 'Test survey and examples repo: fewer, faster tests; examples in their own repository'
closed: 2026-12-28T12:02:04.80231Z
---

Owner, 2026-12-25: survey and compile the list, decide what the tests check and whether there are duplicate or unneeded ones. Not started; the owner said it is for later.

Start from what is measured (rc.60 run on the Linux lane, top-level tests): yoke 10241, bashy 2586, ycode 1675, coreutils 4067, together 18569; about 150 of 5 s or more take 55 of 76 summed minutes. outpost, sh, bash and bashsharp are not in this count yet.

Do:
1. Make the list by program from the test results and source: module, package, test, time, last change. Group it by the behaviour checked; do not read 18,500 tests one by one.
2. Slow tests first, then the largest packages. Per group: what it proves, which contract or story asks for it, and one decision: keep, merge, speed up, move to end-to-end, or drop.
3. A duplicate means the same behaviour at the same level, proven by coverage or by breaking the code and seeing both tests fail; a similar name is not enough.
4. The owner sees the drop list before anything is removed. POSIX and Bash conformance tests and tests of a security or data-loss fix are not dropped.
Acceptance: the committed list with a decision for every group, counts and minutes before and after. Removal is separate work after the owner's yes. Speeding up is 06f7501639b2.

## Checked again, 2026-12-26 (after Sprints 987 and 990 moved the examples and the optional tools)

Still needed. What changed:
- `examples/` is its own repository (dhnt/examples), and `optional/` is gone: its tools are now under `bundled/`, `yoke/`, `custom/` and `toolchain/`. The bashy numbers above are from before the move; measure again on the lane before starting.
- The slow part stayed in bashy. `internal/agentos` on the Mac at the release candidate: 2227 tests, 25 summed minutes, 55 tests over 5 s take 21 of them. Slowest: TestSprintDriveThreeStoriesStallReworkResumeAndMetrics (108 s), TestPromotionStatusLineUnconfigured (107 s), TestTodayAcceptance (87 s).
- Survey the examples repository as its own, short list. A red test there does not block a release (owner, 2026-12-25), so main code comes first.

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Owner, 2026-12-28: not for now. The survey is drafted: 33,111 tests in 65 groups. Its proposals are not decided and no test was removed.
