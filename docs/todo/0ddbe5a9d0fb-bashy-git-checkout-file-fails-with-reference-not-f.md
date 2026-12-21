---
id: 0ddbe5a9d0fb
kind: bug
title: bashy git checkout -- FILE fails with 'reference not found' (legitimate upstream form)
seq: 4947
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T09:30:17.206482Z
---

Agent ran: git checkout -- git/configcmd.go in a yoke checkout to discard a working-tree edit (git-checkout(1): 'git checkout [--] <pathspec>' restores the file from the index). bashy git answered 'checkout: reference not found' and left the file modified. Expected: the file restored from the index, exit 0. Found while doing todo 8a10e79f.
