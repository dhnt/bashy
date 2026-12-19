---
id: e26dd04944ef
kind: bug
title: The lane's copy cannot move forward once an approved proposal has landed upstream another way
seq: 4868
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-19T01:19:43.160095Z
---

Found 2026-12-18 on the shaping-lane runs of Sprint 930. After proposal 3 was approved into yoke's local branch and the same change reached yoke main by a direct commit plus a small fix, 'bashy src upgrade yoke COMMIT' aborted: replaying the local commit conflicted with its own upstream form. The way out was 'bashy src revert yoke --apply', which drops every approved proposal on the local branch, safe only because all of it was upstream. Wanted: upgrade recognizes a local commit whose change is already in the new base and drops it, and names what it kept. Related: af103279daf5, c70337ad737b.
