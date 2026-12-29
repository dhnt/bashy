---
id: 4f83421ccb18
kind: feature
title: 'bashy job start and job submit: one command to a ready workspace, zero questions'
seq: 1798146211
status: todo
priority: p2
created: 2026-12-28T12:37:34.292427Z
---

Split from 317f18a10e4d when Sprint 988 closed on 2026-12-28. That story delivered the safe way to hand in, check, approve, merge and pay. This part is not built: the contractor still runs the fork, clone, branch and pull request commands by hand (README of paid-work in dhnt/examples).

Plan: docs/plan-contracting-with-bashy.md, story 2. Open cases: 1 and 2 (ready workspace with zero questions, or stop and name the one missing step), 4 (private repositories in an organization, read-only), 7 (a stopped start continues), 8 (the owner's side runs the contractor's code in isolation; today only GitHub's own checks run it), 11 (several repositories), 12 (sign-off line).

Do it after the owner's test with two accounts (ef6c6e6236c1), so that what the test shows can change the design. c6d232c976a5, the first real job, names job start in its title: decide then whether it waits for this story.
