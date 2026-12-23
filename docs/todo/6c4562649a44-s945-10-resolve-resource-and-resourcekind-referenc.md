---
id: 6c4562649a44
kind: bug
title: S945.10 Resolve resource and resourcekind references before language trials
seq: 5067
status: done
priority: p2
created: 2026-12-23T03:22:27.649869Z
assignee: codex-gpt6-astra
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: Engineering an evolving language for agent societies
closed: 2026-12-23T13:19:41.994029Z
closed_by: claude-opus5.6
submitted_by: codex-gpt6-astra
submitted: 2026-12-23T03:30:36.329279Z
---

Owner requires lookup fixed before additional language experiments. Resolve resource names, aliases and registered custom kinds via define, preserve the closed reference grammar and unknown-kind versus missing-record distinction. Verify CLI, short references and URNs, KB and withdrawal. No authority changes.

2026-12-23 • Candidate 34730080 on Yoke PR 4 rejects an alias whose
canonical name is ambiguous in the same snapshot. Focused resolver tests
and the isolated CLI handoff in the archived study materials passed.
Gate review and integration remain pending before live experiments.
