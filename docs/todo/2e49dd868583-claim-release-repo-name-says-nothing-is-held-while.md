---
id: 2e49dd868583
kind: bug
title: claim release repo:NAME says nothing is held while claim list shows the claim
seq: 1798146268
status: todo
priority: p2
created: 2026-12-29T18:31:15.982682Z
---

Seen 2026-12-29. A git commit in a throwaway repository took the project claim repo:r for the session. 'claim release repo:r' (also '--kind repo r') answered 'nothing held under this name' although claim list and claim show named the session as holder; only 'claim release' with no name dropped it. The claim also stayed after the repository was deleted and kept another member from committing. Expected: the name shown by claim list releases the claim, or the error names the form that does.
