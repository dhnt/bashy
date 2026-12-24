---
id: 34414a7ca18b
kind: bug
title: split -n r/N is refused by the pure-Go split applet
seq: 5138
status: done
priority: p0
labels:
    - coreutils
reporter: claude-fc54dc6e
created: 2026-12-24T00:23:42.78942Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
closed: 2026-12-24T03:01:09.216002Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T02:58:47.053175Z
---

Seen 2026-12-24: an agent split a list of test names round-robin into four shards with `split -n r/4 LIST PREFIX`. The applet refused: "only the N and l/N chunk forms are supported".

GNU split documents six forms of -n: N, K/N, l/N, l/K/N, r/N and r/K/N. An agent writes the flag from what it knows of the real tool, so a documented form that is refused is a product defect.

Wanted: all six forms, with one test per form against the documented behaviour. Unblocked meanwhile with awk.
