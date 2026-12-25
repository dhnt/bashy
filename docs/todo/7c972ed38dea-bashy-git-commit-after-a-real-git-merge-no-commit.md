---
id: 7c972ed38dea
kind: bug
title: bashy git commit after a real git merge --no-commit drops the second parent
seq: 1798146032
status: todo
priority: p0
created: 2026-12-25T02:09:43.018816Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Found 2026-12-24 by the git round (74db363ab9aa), not started. Real git left MERGE_HEAD; bashy git commit then makes a commit with one parent, exit 0, so the merge is lost from history. Expected: both parents, or a refusal.
