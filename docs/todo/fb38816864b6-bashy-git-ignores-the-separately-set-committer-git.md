---
id: fb38816864b6
kind: bug
title: bashy git ignores the separately set committer (GIT_COMMITTER_NAME, EMAIL, DATE)
seq: 1798146027
status: done
priority: p1
created: 2026-12-25T02:02:52.166387Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:56:05.180544Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T06:24:45.017887Z
---

Split from yoke 290deba38ab6. GIT_AUTHOR_NAME=A GIT_COMMITTER_NAME=C bashy git commit records A for both, exit 0. Found 2026-12-24 on bashy 5b23b5f2.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Root cause: the committer was never resolved and fell back to the author. Author, committer and both dates are now found as git-commit(1) says.

Code: yoke branch `s982-final` (8675b2f9), not on main. Reviewed. The whole git package passes on a Mac.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.

Open: the bashy half. `bashy git commit` passes `-c user.*` as an explicit author; it must pass them as configuration, and the --author-* flags through `git.WithAuthor`. A patch is written and was never run (private handoff folder `regression-2026-12-24`).
