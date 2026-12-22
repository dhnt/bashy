---
id: daf019cd37a0
kind: bug
title: Native git push origin HEAD creates a branch literally called HEAD
seq: 5055
status: todo
priority: p0
created: 2026-12-22T11:39:49.097155Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

Isolated PATH proof during Sprint 385: initialize bare destination and source on main, commit a file, configure origin, run bashy git push -q origin HEAD. Destination refs/heads contains HEAD instead of main. git/git.go Push currently concatenates the branch argument with refs/heads/ even for HEAD. Resolve HEAD to the current local branch and reject detached HEAD with no explicit destination. Verify with a disposable bare repository. No public remote was used in the reproduction.
