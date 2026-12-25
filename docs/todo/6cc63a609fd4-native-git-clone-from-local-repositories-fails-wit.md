---
id: 6cc63a609fd4
kind: bug
title: Native git clone from local repositories fails with object not found
seq: 5033
status: done
priority: p1
created: 2026-12-22T10:44:55.543507Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:53.058455Z
closed_by: claude-opus5.6
---

Backlog since 2026-12-23 (from Sprint 952): still fails: cloning a local repository whose HEAD is detached.

## Original

Reproduced in a normal repository with no gitfile, alternates or submodules. With bashy git, init seed, commit one file, checkout --detach HEAD, edit and commit the file again, then clone the absolute seed path into a new directory. Result: object not found. Create branch published at that same detached commit, clone into another new directory and it succeeds at the correct SHA. Root cause: yoke/git/git.go Clone uses the ordinary go-git clone. external/go-git/repository.go cloneRefSpec fetches branch heads by default. updateReferences sets detached HEAD but its object was never fetched when unreachable from branches or tags. Read-only traversal of every branch and tag on all 19 original sources (zero traversal errors) found precisely the seven failures unreachable: bashsharp, bashy, conform, coreutils, outpost, ycode, yoke. P1 because a valid local checkout cannot be cloned, no data loss observed. Test detached-only HEAD and reachable control against upstream git.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Root cause: stock go-git looks for the detached HEAD of a local repository and never fetched it.

Code: yoke branch `s982-final` (8675b2f9), not on main. Reviewed. The whole git package passes on a Mac.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
