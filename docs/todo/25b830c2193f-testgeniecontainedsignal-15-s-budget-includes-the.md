---
id: 25b830c2193f
kind: test
title: 'TestGenieContainedSignal: 15 s budget includes the child''s cold start (11.8 s idle), killed under host load (test timing budget)'
seq: 5011
status: done
priority: p2
labels:
    - agentos
created: 2026-12-21T22:02:12.48447Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T09:25:43.318303Z
closed_by: claude-opus5.6
---

rc.59 re-freeze b19dc50c (bashy fbace1c4), gate host Linux lane: dag test failed TestGenieContainedSignal with 'interrupt: signal: killed' after 15.01 s, at about 13:43 while the host load average was near 44 (cross-build, POSIX bundle, Bash gate, shape judge in parallel). Not failing at the first freeze 0fbc16a2. Isolated at the same commit and lane, load 0.28: PASS x3 (11.83 s cold, then 0.12 s and 0.11 s). internal/agentos/genie_contained_test.go:183 wraps the whole child (re-exec of the test binary, cold start included) in context.WithTimeout 15 s, so a slow first start under load reaches the deadline and the context kills the child before the interrupt. The re-roll changed no code this test exercises (bashy: P7 test, shape contract, pins; yoke: git/ only; outpost; ycode pins). Classification: test defect (timing budget), exposed by load. Fix: start the deadline after the child signals readiness (the contain marker), or give the cold start its own budget.

2026-12-24: failed again in the rc.60 comparison run on Linux, 'signal: killed' after 15.02 s, under load.
