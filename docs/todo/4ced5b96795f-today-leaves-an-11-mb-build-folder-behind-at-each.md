---
id: 4ced5b96795f
kind: bug
title: Today leaves an 11 MB build folder behind at each stopped refresh
seq: 1798146129
status: todo
priority: p1
labels:
    - disk
created: 2026-12-27T08:37:47.30139Z
sprint: 992
sprint_id: 434b5f0c-3594-53de-8379-e65c207ee861
sprint_title: 'bashy fits a small computer: it watches, cleans up and reminds who caused the growth'
---

See docs/plan-bashy-fits-a-small-computer.md, story 1. Root cause: bash polyglot/go.go RunProgram compiles the apps script's Go block on every run, with TMPDIR set to the page's data folder by yoke pkg/shape/contain; a stopped run never removes Go's work folder. 10,213 folders, 112 GB in five days. Compile once per source, module files and Go version; keep the work folder in bashy's own temp root. Proof: 200 refreshes, half stopped, no new folder, one compile.
