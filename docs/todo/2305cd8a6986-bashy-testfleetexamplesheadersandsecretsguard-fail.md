---
id: 2305cd8a6986
kind: bug
title: 'bashy TestFleetExamplesHeadersAndSecretsGuard fails: 15 fleet example tool files where 16 expected, crewai.yaml lacks a ''# status:'' header'
seq: 5060
status: todo
priority: p2
labels:
    - test
    - bashy
created: 2026-12-22T12:52:04.068416Z
sprint: 957
sprint_id: 44c410df-a8f2-5800-8711-f02a9a626999
sprint_title: 'Stale test expectations and non-hermetic tests: eight red tests on yoke 9d3a3f2e / bashy eff40172'
---

Fails at bashy eff40172 on the dev box (2026-12-22), also with every BASHY_* session variable removed and TMPDIR=/tmp/rt; named among the 18 tests of cc5c479bd122 (broad); this story takes only this one.

fleet_examples_test.go:220: expected 16 tool files, found 15.
fleet_examples_test.go:248: crewai.yaml: missing '# status:' line in header comment.

Likely a test or example defect rather than product: an example tool file was removed or renamed without updating the count, and crewai.yaml was added or edited without the required header. Find the commits (git log on the fleet examples directory the test reads) and fix the side that drifted; keep the secrets guard intact.

Done when: cause recorded here; the test passes on the dev box and the Linux gate lane; go test -short ./internal/agentos/ shows no other change by name.
