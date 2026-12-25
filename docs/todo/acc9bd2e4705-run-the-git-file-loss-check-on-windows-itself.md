---
id: acc9bd2e4705
kind: test
title: Run the git file-loss check on Windows itself
seq: 1798146019
status: todo
priority: p1
labels:
    - git
    - windows
created: 2026-12-25T01:23:25.221759Z
---

The p0 data-loss fixes of 2026-12-24 (yoke todos 1cde30297c94, addfc0d25f93) are tested on macOS and Linux against real git; for Windows only vet and the build were done. The Windows host has no real git and none may be put there. Do: run the cases of the git loss check there with bashy git only, make the repositories with bashy git too, and compare the files left with the lists that real git leaves on Linux. worktree add and submodule add setups need forms that bashy git does not serve; make those repositories on Linux and copy them. Before the next release.
