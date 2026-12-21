---
id: 7cc5c2430d73
kind: bug
title: bashy git log A..B refused by the native engine (refused legitimate flag)
seq: 4997
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T18:50:51.580824Z
---

Sighting (rc.59 release work, 2026-12-21): in a yoke clone, `bashy git log --oneline 1d977d1c..FETCH_HEAD` failed: 'git log --oneline 1d977d1c..FETCH_HEAD is not served by the native git engine; retry with --external=true'. Expected: the commits reachable from FETCH_HEAD and not from 1d977d1c, as documented for git log revision ranges (gitrevisions(7)). Task: reviewing yoke review/2c6cfe42-git-kit-forms for the release call. Unblocked with --external=true; that does not replace the fix. Fix: serve A..B (and A...B, ^A B) in native log with a test against host git per form.
