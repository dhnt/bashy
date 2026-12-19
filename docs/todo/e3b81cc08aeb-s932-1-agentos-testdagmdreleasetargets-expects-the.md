---
id: e3b81cc08aeb
kind: bug
title: S932.1 agentos TestDagMdReleaseTargets expects the release-dist stages from before Sprint 850
seq: 4875
status: done
priority: p1
reporter: instance/eb66c4b2-e917-4023-8594-2347b3d4f7ee
created: 2026-12-19T04:00:11.752158Z
assignee: pool-t5f3owntjxx3ilra
sprint: 932
sprint_id: 1cc692bf-d4bc-564a-abf2-4248ba39d7f5
sprint_title: 'Close-gate regressions from Sprint 850: two stale agentos tests'
points: 1
closed: 2026-12-19T06:04:12.899552Z
closed_by: pool-t5f3owntjxx3ilra
submitted_by: pool-t5f3owntjxx3ilra
submitted: 2026-12-19T05:51:07.183345Z
parent: de1ecf7df60b
depth: 1
---

Found at Sprint 931's close gate on the gate host; reproduced on the dev box at bashy 0db5cbdf on 2026-12-19 (`GOWORK=off go test -count=1 -run 'TestDagMdReleaseTargets$' ./internal/agentos`).

Root cause (test defect, not a product defect). Sprint 850 added two stages to the `release-dist` target on purpose: `release closure preload` after the module download, and `release closure verify` in front of the preflight build (bashy 7a878c82), and `release closure receipt` in front of `dag receipt` (17c7e0cc). `release-dist` now records seven stages. The test at `internal/agentos/dag_release_test.go` still lists six in `order` and fails at the length check (line 199, "unexpected stages"). Sprint 850 updated the tests under `tools/release` and did not run this one.

Fix: update the expected stage list in this one test to the seven stages `dag.md` runs, in order, and assert the three closure steps by name so that dropping one fails the test. Do not change `dag.md` or any file outside this test.

Keep working: the test's later cases are unchanged and still pass: ambiguous signing notes publish nothing, and a failed verification stops before `dag dist` and `dag receipt`.

Acceptance: the named test passes on the gate host at the final commit with `GOWORK=off`; the diff touches `internal/agentos/dag_release_test.go` only; no assertion is removed or loosened other than the stage list.

No contract change: the release pipeline has no CONTRACT.md. Tests decide; no independent review.
