---
id: 7cc5c2430d73
kind: bug
title: bashy git log A..B refused by the native engine (refused legitimate flag)
seq: 4997
status: done
priority: p1
labels:
    - git
created: 2026-12-21T18:50:51.580824Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 2
closed: 2026-12-24T03:00:37.536289Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:44.828961Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still refused. Do it with 355c4e3f6590: one change to git log.

## Original

Sighting (rc.59 release work, 2026-12-21): in a yoke clone, `bashy git log --oneline 1d977d1c..FETCH_HEAD` failed: 'git log --oneline 1d977d1c..FETCH_HEAD is not served by the native git engine; retry with --external=true'. Expected: the commits reachable from FETCH_HEAD and not from 1d977d1c, as documented for git log revision ranges (gitrevisions(7)). Task: reviewing yoke review/2c6cfe42-git-kit-forms for the release call. Unblocked with --external=true; that does not replace the fix. Fix: serve A..B (and A...B, ^A B) in native log with a test against host git per form.
