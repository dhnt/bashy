---
id: 378d873ffc21
kind: bug
title: 'bashy stat -c ''%A'' (permission string) is refused: ''format directive %A is not supported by pure-Go coreutils'''
seq: 4966
status: todo
priority: p0
labels:
    - coreutils
reporter: claude-opus5.5
created: 2026-12-21T11:37:17.251954Z
---

Seen 2026-12-21 on the new dev machine (installed bashy dev bc8b542), checking file modes after creating a key: 'stat -c "%A %n" FILE...' failed with 'stat: format directive %A is not supported by pure-Go coreutils'. GNU stat documents %A (access rights in human-readable form, e.g. -rw-------) alongside %a. Expected: the same output as GNU stat for %A, with a test against the documented format for a file, a directory and a symlink. Worked around with ls -l, which never replaces the fix (owner rule on refused documented flags).
