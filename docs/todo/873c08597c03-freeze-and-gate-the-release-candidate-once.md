---
id: 873c08597c03
kind: task
title: Freeze and gate the release candidate once
seq: 5173
status: todo
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T07:23:38.738239Z
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
---

- All modules at their origin heads, `bashy mod drift` with no stale row, umbrella gitlinks equal to the heads, forward only.
- The outpost and bashy yoke pins both contain "git: refuse unsafe paths before writing" (daef04cbf64f).
- `bashy dag test-bash-gate` both modes 86/86 by name, e2e gate, real-agent lanes, licence and vulnerability gate, Linux run of the Sprint 966 fixes.
- Before release-dist: replace bashy and outpost together on the Windows QA host with outpost running; one real-image lane on the gate host.
- Known red tests are listed by name; any other failure blocks.
