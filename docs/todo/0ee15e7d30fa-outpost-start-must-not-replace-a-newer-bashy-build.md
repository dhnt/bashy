---
id: 0ee15e7d30fa
kind: bug
title: outpost start must not replace a newer bashy build with its own older release
seq: 1798146153
status: todo
priority: p2
labels:
    - outpost
created: 2026-12-27T11:28:54.44046Z
---

Root cause, read 2026-12-27: `outpost/cmd/outpost/bashy.go`, `reconcile`. Once
per start the outpost compares the bashy beside it with its own version and
installs the matching release when they differ. Only a build whose version is
exactly `dev` is left alone. A `v1.0.0-rc.64-dev` build next to an rc.63
outpost is therefore rolled back in silence to rc.63 at the next restart, and
`bashy self update` looks as if it was undone.

Expected: a local build newer than the outpost's version stays, and the log
names the choice. An older bashy is still brought up to the matching release,
so the fleet roll keeps working. Red first: a newer `-dev` build beside an
older outpost.

Workaround: `bashy self build --version dev`.
