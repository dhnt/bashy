---
id: 46c9a921a1db
kind: task
title: 'examples/test_catalog.py red at bashy head: examples/source has no catalog row'
seq: 576
status: todo
priority: p2
created: 2026-12-19T19:12:27.293997Z
---

Baseline failure found by Sprint 937 (not caused by it). At bashy d07c64ec (and since 2c73f8a3 'source ls: list intake presets through the watch catalog', 2026-12-18), python3 -B examples/test_catalog.py fails test_index: AssertionError: 'source' not found in {...families...} — the new examples/source folder (source.bsh, source_test.go, go.mod) has no row in examples/catalog.yaml. Fix: add a catalog row for source/source.bsh (or move the folder). Reproduced on the gate lane with python 3.13.16. Sprint 937's end gate runs this test; 937 reports it as a pre-existing failure, not a regression.
