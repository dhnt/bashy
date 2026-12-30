---
id: c9ea310aba1b
kind: task
title: 'Service tests: the Klatch roster checks are not run'
seq: 1798146274
status: todo
priority: p2
created: 2026-12-29T21:20:14.286726Z
---

Left open by 192f93a6 (2026-12-29). The scenarios multisat and members report the Klatch roster checks (team topic, one-to-one connection) as "not run", because the released Klatch 1.2.7 is older than the roster call they need. All other checks pass. Wanted: a Klatch release that has the call, or a run with its source, so that these checks run too.
