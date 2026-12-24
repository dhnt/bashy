---
id: 0d38953dfe57
kind: bug
title: Verify child process environment handling in command wrappers
seq: 5205
status: todo
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T11:15:06.375478Z
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
---

Check timeout, nice, env and xargs against shell export and unset semantics. Include direct calls, functions and subshells in the regression tests. Retain the existing shell compatibility gates.
