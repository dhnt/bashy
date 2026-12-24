---
id: 7708ba76f537
kind: bug
title: 'Opening a database lists every parent folder: slow when one of them is large'
seq: 5219
status: todo
priority: p2
labels:
    - yoke
    - db
created: 2026-12-24T18:30:00.357905Z
---

After the release. Old, not new in rc.60.

yoke `pkg/dbstore` `realCase` finds the on-disk spelling of a path by reading (os.ReadDir, sorted) every parent folder in full, on every open. With 128000 entries in one parent folder, 50 inserts from two processes took 11 to 20 s instead of 0.2 s, and one lexical knowledge query 0.7 s; tests with 1 to 20 s limits failed.

Root cause proven by the same test binary with an empty TMPDIR: 0.20 s.

Done when: an open does not depend on the number of files beside the database (skip the listing when the path as given is already the on-disk spelling, or ask the system for the real path), a wrong-case path still resolves to one identity on a case-insensitive volume, and a test with a large sibling folder holds the time.
