---
id: 984a7de602da
kind: bug
title: 'Contract judges: compile the go test packages before the clock starts'
seq: 5245
status: todo
priority: p2
labels:
    - shapeware
    - test
created: 2026-12-24T20:21:13.469101Z
---

After rc.60. Measured 2026-12-24 with shapeware/hitl on the Linux gate lane, 5 CPUs.

An assertion of the form `session gotest PKG NAME` has 30 s. It runs `go test` twice (first -list, then -run), so it links the test binary twice. The tests themselves take under 0.2 s. For pkg/webconsole the first compile takes 168 s with an empty cache; with a warm cache one pass took 17 s on a busy host. Result: INCONCLUSIVE 'command timed out after 30s' for A-36 in two runs and for A-38 in one, with no defect behind it.
The build task does not help: it builds with CGO_ENABLED=0, while judge.sh starts the assertions with a clean environment, so cgo is on and the cache keys differ. A CPU limit set through GOMAXPROCS or GOFLAGS is lost there too; taskset works.

Wanted: the test task (or the launcher) compiles the packages the contract names before the first assertion, with the same settings as the assertions. Keep the 30 s limit. Better still: one compiled test binary per package, used for -list and -run. The launcher is shared (examples/shapeware/lifted-surface), so check the other surfaces that use gotest.
