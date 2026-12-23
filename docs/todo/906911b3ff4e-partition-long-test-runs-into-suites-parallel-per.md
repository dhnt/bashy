---
id: 906911b3ff4e
kind: enhancement
title: 'Partition long test runs into suites: parallel, per-suite evidence, rerun only failed suites'
seq: 97
status: assigned
priority: p1
labels:
    - test
created: 2026-11-10T20:37:23.405538Z
assignee: agy-gemini4-carbon
---

STEP 1, build only this now (owner's go, 2026-12-23): split bashy `internal/agentos` by test name into groups that run at the same time.

- Extend what exists (scripts/test-groups.txt and the bashy dag targets). No new runner.
- Build the test binary once and run the groups from it. Each group gets its own temp folder and HOME.
- Balance groups by measured time. A new test must land in a group by itself, never be left out: the run fails if the groups together do not cover exactly the package's test list.
- Cap how many groups run at once from the machine's CPUs and memory.
- A failure prints the test name and the command that reruns only that test.
- A test that fails only when groups run together: find the shared resource and fix it, or keep that test in a group that runs alone. No skips, no longer timeouts to hide it.

Acceptance: on the Linux gate host, the same commit run whole and run split gives the same tests with the same results, compared by name; the split run is green three times in a row; both times are recorded here. Target: about 5 minutes instead of 24.

Then leave this story open for the remaining steps below, which stay in the backlog.

## Full story

Operator direction 2026-11-10 after S606/S583 closure ran 3h+ over, largely re-running unrelated tests.

Goal: a long gate is a set of named suites (package sets or e2e scenarios). Suites run in parallel within resource caps. Each suite writes its own evidence record. A failure reruns only that suite. Unchanged suites reuse evidence.

1. One suite manifest per repo. bashy already has scripts/test-groups.txt (core, agentos, frontend, tooling, examples, e2e). Add the same for yoke and outpost: package sets, with heavy packages (bashy internal/agentos ~260s, yoke pkg/fleet ~70s) sharded by -run patterns.
2. Runner: bashy dag targets per suite (-j N -k), not a new runner. The e2e harness scenarios are suites too.
3. Per-suite evidence: suite name, source SHAs, input key (hash of the suite's package dependency closure), result, failing test names, duration. Comparison by test name, never by count.
4. Rerun: only failed or changed suites. A suite whose input key matches green evidence is reused and marked reuse.
5. E2e: cache the build stage by source SHAs (no rebuild or reship when unchanged). Optional E2E_KEEP fixture for iterating on one scenario, never for closure evidence.

Acceptance: a deliberately failing package reruns only its suite; an unchanged suite reuses its evidence; the closure evidence lists suites with fresh/reuse provenance.

Measured 2026-12-23 on Sprint 963's Linux gate: internal/agentos took 1450 s for 2203 tests, run one at a time (load 2 on 32 CPUs). The 10 slowest tests are 56% of the time, the 30 slowest 85%; the longest single test is 178 s. The sprint ran this package three times. Smallest useful first step: split this one package by test name into groups that run at the same time. The other steps can wait.
