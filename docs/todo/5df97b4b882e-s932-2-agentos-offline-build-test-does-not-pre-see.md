---
id: 5df97b4b882e
kind: bug
title: S932.2 agentos offline build test does not pre-seed the Go source archive a sealed build now needs
seq: 4876
status: done
priority: p1
reporter: instance/eb66c4b2-e917-4023-8594-2347b3d4f7ee
created: 2026-12-19T04:00:12.165088Z
assignee: pool-t5f3owntjxx3ilra
sprint: 932
sprint_id: 1cc692bf-d4bc-564a-abf2-4248ba39d7f5
sprint_title: 'Close-gate regressions from Sprint 850: two stale agentos tests'
points: 1
closed: 2026-12-19T06:04:24.281826Z
closed_by: pool-t5f3owntjxx3ilra
submitted_by: pool-t5f3owntjxx3ilra
submitted: 2026-12-19T05:51:07.999826Z
parent: df7535441d87
depth: 1
---

Found at Sprint 931's close gate on the gate host; reproduced on the dev box at bashy 0db5cbdf on 2026-12-19 (`GOWORK=off go test -count=1 -run 'TestBashyBuildOfflineShellScriptsAndMockOCIPlumbing$' ./internal/agentos`).

Root cause (test defect, not a product defect). Since Sprint 850 (bashy e489f037) the build image rebuilds Go from pinned source, so `roll-toolchains` in `dag.md` always fetches `go<version>.src.tar.gz` against `go_source_sha256` from the lock, and a sealed build refuses to download it. The test at `internal/agentos/self_fixedpoint_test.go` (its step "pre-seeded tarballs that match a lock's pins serve the sealed build") writes a lock with no `go_source_sha256` and pre-seeds only the binary Go archive and Zig, so `build.sh seed` stops with "a sealed build refuses to download .../go1.27.4.src.tar.gz". Sprint 850 updated `tools/bashy-build/bashy_build_test.go` and did not run this one.

Fix: in this test only, add the source pin to the custom lock and pre-seed a matching source archive through `BASHY_GO_SOURCE_TARBALL`, as `tools/bashy-build/README.md` describes. Read `roll-toolchains` first and seed what it reads today, nothing more. Do not change `dag.md`, the lock or the build scripts.

Keep working: every other step of the test, in particular the two that prove a sealed build fails closed: a corrupt Go archive is refused before any download or container run, and nothing reaches the container engine before the toolchains are staged.

Acceptance: the named test passes on the gate host at the final commit with `GOWORK=off`; the diff touches `internal/agentos/self_fixedpoint_test.go` only; no fail-closed assertion is removed or loosened.

If the test still fails after the archive is seeded, stop and record the next failure by name on the thread before changing anything else: it would be a second cause and is not in this story.

No contract change: the build image has no CONTRACT.md. Tests decide; no independent review.
