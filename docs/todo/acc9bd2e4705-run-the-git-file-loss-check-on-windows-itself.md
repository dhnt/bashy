---
id: acc9bd2e4705
kind: test
title: Run the git file-loss check on Windows itself
seq: 1798146019
status: done
priority: p1
labels:
    - git
    - windows
created: 2026-12-25T01:23:25.221759Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:29.627496Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-25T06:41:49.606955Z
---

The p0 data-loss fixes of 2026-12-24 (yoke todos 1cde30297c94, addfc0d25f93) are tested on macOS and Linux against real git; for Windows only vet and the build were done. The Windows host has no real git and none may be put there. Do: run the cases of the git loss check there with bashy git only, make the repositories with bashy git too, and compare the files left with the lists that real git leaves on Linux. worktree add and submodule add setups need forms that bashy git does not serve; make those repositories on Linux and copy them. Before the next release.
