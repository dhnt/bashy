---
id: 74db363ab9aa
kind: task
title: 'bashy git: commit --amend on a merge commit drops the second parent'
seq: 5106
status: todo
created: 2026-12-23T13:01:03.07222Z
---

Product defect, data loss in history. In a yoke clone, git merge --no-ff made 21561ae6; git commit --amend -m MSG on it produced c9bf21df with only the first parent 34730080, silently. Real git keeps all parents. Expected: amend preserves every parent. Same session: git push origin HEAD:main refused as 'malformed refspec' though real git accepts it (full refs/heads/SRC:refs/heads/DST used instead). Add a test per case.
