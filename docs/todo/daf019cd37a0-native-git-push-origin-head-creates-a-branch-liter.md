---
id: daf019cd37a0
kind: bug
title: Native git push origin HEAD creates a branch literally called HEAD
seq: 5055
status: done
priority: p0
created: 2026-12-22T11:39:49.097155Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:31.419513Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:43.687236Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: git push origin HEAD succeeds and creates refs/heads/HEAD on the remote. Wrong result with no error, so before the refused forms. Detached HEAD with no destination is refused with the command to use.

## Original

Isolated PATH proof during Sprint 385: initialize bare destination and source on main, commit a file, configure origin, run bashy git push -q origin HEAD. Destination refs/heads contains HEAD instead of main. git/git.go Push currently concatenates the branch argument with refs/heads/ even for HEAD. Resolve HEAD to the current local branch and reject detached HEAD with no explicit destination. Verify with a disposable bare repository. No public remote was used in the reproduction.
