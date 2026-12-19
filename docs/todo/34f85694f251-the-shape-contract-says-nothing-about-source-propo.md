---
id: 34f85694f251
kind: enhancement
title: The shape contract says nothing about source proposals, and its judge cannot cite a Go test
seq: 4863
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-19T00:26:16.092062Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). bashy/shapeware/shape/CONTRACT.md has no assertion for shape wish src/REPO, and its launcher has no 'session gotest' as the chain-of-command and agent-identity surfaces do. The four fixes of 2026-12-18 are proven by Go tests the contract cannot cite; they are listed there as not yet asserted.
