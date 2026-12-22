---
id: 0c687945e71e
kind: bug
title: Build tag matrix cannot locate the managed Go toolchain
seq: 5049
status: todo
priority: p2
created: 2026-12-22T11:16:16.175462Z
sprint: 385
sprint_id: ba7c814a-ff9a-52db-bc79-f24b804f94ff
sprint_title: Official POSIX certification preparation
---

Venue. On bashy 38f0fd4e, dag test stopped in scripts/test-build-tag-matrix.sh lines 25 and 33. Bare go was absent on PATH though bashy go worked. Exposing the managed toolchain adapter on PATH passed lean and reached the engine build. Verify matrix tool lookup from a fresh installation.
