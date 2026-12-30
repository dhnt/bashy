---
id: 85495c3dbe66
kind: task
title: 'Full tests: a test empties the log of its part, eight results are lost'
seq: 1798146293
status: todo
created: 2026-12-30T00:38:41.03991Z
---

scripts/test-groups.sh writes the log of each shard straight to a file. TestCapGovernsShellOwnEffects writes to its own standard output as a file, which truncates that log, so the results of the tests before it are reported as MISSING although they ran. Seen on Linux at 3907c3b30, shard rest-2, 8 tests; alone they pass.
Fix: give the test binary a pipe instead of a file for standard output (keep the exit code of the test binary), or give the child in that test its own output file.
Acceptance: the agentos shards report 0 MISSING.
