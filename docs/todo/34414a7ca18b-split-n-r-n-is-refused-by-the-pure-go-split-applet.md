---
id: 34414a7ca18b
kind: bug
title: split -n r/N is refused by the pure-Go split applet
seq: 5138
status: todo
priority: p0
labels:
    - coreutils
reporter: claude-fc54dc6e
created: 2026-12-24T00:23:42.78942Z
---

Seen 2026-12-24: an agent split a list of test names round-robin into four shards with `split -n r/4 LIST PREFIX`. The applet refused: "only the N and l/N chunk forms are supported".

GNU split documents six forms of -n: N, K/N, l/N, l/K/N, r/N and r/K/N. An agent writes the flag from what it knows of the real tool, so a documented form that is refused is a product defect.

Wanted: all six forms, with one test per form against the documented behaviour. Unblocked meanwhile with awk.
