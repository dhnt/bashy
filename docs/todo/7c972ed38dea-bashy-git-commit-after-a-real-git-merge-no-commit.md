---
id: 7c972ed38dea
kind: bug
title: bashy git commit after a real git merge --no-commit drops the second parent
seq: 1798146032
status: done
priority: p0
created: 2026-12-25T02:09:43.018816Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:27.745249Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T06:41:49.035355Z
---

Found 2026-12-24 by the git round (74db363ab9aa), not started. Real git left MERGE_HEAD; bashy git commit then makes a commit with one parent, exit 0, so the merge is lost from history. Expected: both parents, or a refusal.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Root cause: git keeps the merged commits in MERGE_HEAD, and go-git does not know that file. The commit now takes its parents from it and ends the merge; amend, a commit of some paths and unmerged files are refused with nothing changed.

Found on the way: go-git's add changed one conflict stage and left the others, so an added path stayed unmerged. Fixed in the same commit.

Code: yoke branch `s982-final` (8675b2f9), not on main. The whole git package passes on a Mac. **Not reviewed: needs a second reader.**

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
