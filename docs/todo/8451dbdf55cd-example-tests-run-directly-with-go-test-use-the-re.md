---
id: 8451dbdf55cd
kind: test
title: Example tests run directly with go test use the real home
seq: 5198
status: todo
priority: p3
labels:
    - examples
created: 2026-12-24T09:47:25.038946Z
---

bashy dag test-examples gives the example tests a temporary home. A direct 'go test' in one example module does not: about 45 test files pass the real home on, 26 more set only HOME or only BASHY_HOME. On 2026-12-24 examples/shape-feed filed two sample defects as real requests that way; it isolates itself since. Wanted: one small shared helper for the other modules, taken over when a module is touched anyway; no sweep. Pattern: childEnv and the outer-home check in examples/shape-feed/shape_feed_test.go.
