---
id: 47541ae4a33a
kind: enhancement
title: 'Paid work: small points from the last review'
seq: 1798146210
status: todo
priority: p3
created: 2026-12-28T12:37:07.405649Z
---

From Sprint 988, review of 2026-12-28 (accepted; none of these allows a wrong approval, merge or payment).

- Repeat the ledger check in job post, job award and job onboard, not only in job create and the contractor's first commands, so that a downgraded bashy is refused early there too.
- Mark three more file spellings for the owner's attention: .jsonc, Containerfile and installer.*.
- On the approve and pay paths, say which command to repeat when GitHub cannot be reached; today the text always names job check.

Done when each has a test in dhnt/examples paid-work.
