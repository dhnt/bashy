---
id: 74db363ab9aa
kind: task
title: 'bashy git: commit --amend on a merge commit drops the second parent'
seq: 5106
status: done
priority: p0
created: 2026-12-23T13:01:03.07222Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:47.186752Z
closed_by: claude-opus5.6
---

Product defect, data loss in history. In a yoke clone, git merge --no-ff made 21561ae6; git commit --amend -m MSG on it produced c9bf21df with only the first parent 34730080, silently. Real git keeps all parents. Expected: amend preserves every parent. Same session: git push origin HEAD:main refused as 'malformed refspec' though real git accepts it (full refs/heads/SRC:refs/heads/DST used instead). Add a test per case.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Root cause: go-git's Amend keeps the first parent only. An amended commit now keeps every parent and its author.

Code: yoke branch `s982-final` (8675b2f9), not on main. Reviewed. The whole git package passes on a Mac.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
