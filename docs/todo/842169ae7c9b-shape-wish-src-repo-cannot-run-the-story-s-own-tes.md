---
id: 842169ae7c9b
kind: bug
title: 'shape wish src/REPO cannot run the story''s own tests: the gate is the repository''s light gate only'
seq: 4858
status: done
priority: p1
labels:
    - shaping
created: 2026-12-19T00:26:14.543321Z
closed: 2026-12-19T00:31:21.198841Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). yoke's per-change gate is go vet on five packages, none of them the ones the story changed, so the proposal's recorded test and shape verify passed without running the story's test. Fix: shape wish src/REPO --test CMD runs the story's tests after the repository gate and records them; verify and approve already refuse a proposal whose recorded test failed.
