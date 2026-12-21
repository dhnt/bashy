---
id: 472edbb72e49
kind: bug
title: bashy git branch --contains (and -r --contains) is not served natively
seq: 4950
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T09:57:10.453776Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Agent ran: git branch -r --contains HEAD in a yoke checkout, to see whether a local commit was on a remote branch (git-branch(1) documents --contains <commit>). bashy git answered 'not served by the native git engine; retry with --external=true' and ran nothing. Expected: the branches (remote with -r) whose tip contains the commit, one per line, as host git prints them. Test against host git with local, remote and both (-a) forms.
