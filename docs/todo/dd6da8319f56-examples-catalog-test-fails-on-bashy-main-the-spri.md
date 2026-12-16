---
id: dd6da8319f56
kind: bug
title: 'examples catalog test fails on bashy main: the sprint-drive folder has no catalog entry'
seq: 4709
status: todo
priority: p2
labels:
    - examples
created: 2026-12-16T21:24:12.393228Z
---

Observed 2026-12-16 on bashy main (before and after f13ed196): `python3 -B examples/test_catalog.py` fails in CatalogTest.test_index with "'sprint-drive' not found": every folder under examples/ must have a row in examples/catalog.yaml, and examples/sprint-drive (added under Sprint 905, last touched by 699893f3) has none. It was already failing before the gpu-box example was merged; the two rows added for gpu-box and talking-pet pass the same test.

Root cause: the sprint-drive example was added without its catalog row; the test is not part of what its change ran.

Fix: add the sprint-drive row to examples/catalog.yaml, then run the test. Consider running test_catalog.py wherever an examples/ folder is added.
