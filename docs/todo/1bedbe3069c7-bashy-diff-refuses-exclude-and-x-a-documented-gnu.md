---
id: 1bedbe3069c7
kind: bug
title: bashy diff refuses --exclude (and -x), a documented GNU diff flag
seq: 1798146006
status: todo
priority: p0
labels:
    - diff
    - coreutils
reporter: claude-7249fcad
created: 2026-12-24T23:50:45.766824Z
---

Written: diff -r --exclude=.git A B, to compare two checkouts. Answer: 'diff: unknown flag: --exclude'. Expected GNU diff behaviour: -x PAT, --exclude=PAT (repeatable) and -X FILE, --exclude-from=FILE skip files and folders whose base name matches the pattern. One test per flag against the documented behaviour of GNU diff. Workaround: /usr/bin/diff.
