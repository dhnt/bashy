---
id: de3088ff81d7
kind: enhancement
title: 'bashy git checkout and switch: serve the remaining host git forms'
seq: 5166
status: todo
priority: p2
labels:
    - git
created: 2026-12-24T06:46:39.602695Z
---

Left over from 676ed25e. Compared with host git on 2026-12-23. Each of these
is refused and changes nothing, so no work is lost:

- checkout -f BRANCH (the engine has it, the front door refuses the flag)
- checkout --detach BRANCH, switch --detach REV
- checkout NAME and switch NAME when only origin/NAME exists
- checkout -b NAME --track REMOTE/BRANCH, checkout -t REMOTE/BRANCH
- checkout - and switch -
- checkout --orphan NAME
- checkout -f REV with a local change, when REV adds a new directory: fails
  with "entry not found" (go-git; the engine only, seen on main too)
- checkout -b NAME on a branch with no commit yet
- checkout REV -- FILE and checkout REV FILE

Output only: host git lists the kept local changes ("M<tab>f") and prints
"Already on 'main'"; bashy prints neither.

Kept on purpose: when a directory becomes a file and holds an ignored file,
host git deletes that file; bashy refuses and names it.
