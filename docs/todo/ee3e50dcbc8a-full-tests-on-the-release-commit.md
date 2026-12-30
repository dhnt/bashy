---
id: ee3e50dcbc8a
kind: test
title: Full tests on the release commit
seq: 1798146218
status: assigned
priority: p0
created: 2026-12-28T13:16:17.395978Z
assignee: claude-opus5.6
sprint: 997
sprint_id: 198307fa-c116-54cd-8718-04b1a873bf51
sprint_title: Release v1.0.0-rc.64
---

Plan: docs/plan-release-rc64.md, step 3. On the test machines, not on a developer's Mac: internal/agentos in its six parts and the other suites on Linux, the Windows suites, the 86 Bash 5.3 cases in both modes, the 16 starter cases. The last two were not run on the stopped build. Tests that fail only under load are repeated alone, and both results are written down.
