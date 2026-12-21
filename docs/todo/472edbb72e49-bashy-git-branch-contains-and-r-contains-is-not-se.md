---
id: 472edbb72e49
kind: bug
title: bashy git branch --contains (and -r --contains) is not served natively
seq: 4950
status: done
priority: p0
labels:
    - git
created: 2026-12-21T09:57:10.453776Z
closed: 2026-12-21T10:17:19.408443Z
---

Agent ran: git branch -r --contains HEAD in a yoke checkout, to see whether a local commit was on a remote branch (git-branch(1) documents --contains <commit>). bashy git answered 'not served by the native git engine; retry with --external=true' and ran nothing. Expected: the branches (remote with -r) whose tip contains the commit, one per line, as host git prints them. Test against host git with local, remote and both (-a) forms.

## Consolidated, 2026-12-21

The same work as todo 3bbc62b7 (Sprint 949): the bashy git parity gaps are one story there, and this case is acceptance line 3. Evidence from here is copied to it. Work continues there.
