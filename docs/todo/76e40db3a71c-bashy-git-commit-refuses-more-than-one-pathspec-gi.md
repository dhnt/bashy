---
id: 76e40db3a71c
kind: bug
title: 'bashy git commit refuses more than one pathspec: ''git commit -F - -- A B C D'' fails with ''accepts at most 1 arg(s), received 4'''
seq: 4809
status: done
priority: p0
labels:
    - git
created: 2026-12-18T20:06:28.611551Z
closed: 2026-12-20T10:33:15.764262Z
---

Seen 2026-12-18 in the umbrella checkout, bashy dev 8fd3574, through the shell's git function. Real git accepts any number of pathspecs after --, and committing by pathspec is the rule in a shared checkout. Expected: the listed paths are committed and other staged paths are left alone. Got: exit 1, nothing committed. Worked around with the host git. Related: 794d5a0e (git agent flag wishes).
