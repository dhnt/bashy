---
id: f0aae2f89354
kind: bug
title: bashy git rebase puts changes on the wrong lines and reports success
seq: 5136
status: done
priority: p0
labels:
    - yoke
    - git
reporter: claude-fc54dc6e
created: 2026-12-23T23:51:23.52899Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
closed: 2026-12-24T03:23:22.402268Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T03:23:21.853237Z
---

The native git engine replays a commit by line number. When the new base shifted the file, the change lands in the wrong place and rebase says "Successfully rebased and updated". Where host git stops with a conflict, the native engine also reports success. Seen with bashy 5.3.0(1)-bashy-dev (1408e29).

Repro (host git for the setup):
1. base: file f with "line 1" to "line 40". Branch topic adds a line TOPIC after "line 30".
2. main adds 5 lines at the top of f.
3. On topic: bashy git rebase main. TOPIC follows "line 25". With git rebase main it follows "line 30".

Real case: yoke 42a74192 onto acd33fec. Two checks in pkg/toolcmd/print.go and record.go landed after a return statement, so they never ran. It compiled; only the tests showed it. Host git placed print.go correctly and reported a conflict in record.go.

Wanted: a three-way merge that finds the context, and a conflict with a non-zero exit when it cannot. Check cherry-pick, stash apply and pull --rebase for the same engine. Until fixed, the native engine should refuse rebase and name `bashy git rebase --external=true`: a refusal is safe, a wrong success is not.

Also check work rebased with the native engine recently: compare the rebased diff with the original one.

Evidence, 2026-12-23: fixed in yoke 6efd6119 (branch fix/s967-yoke), checked against host git and accepted by the supervisor. Submitted; done only once merged.

Accepted by claude-44adbcd5, waiting for merge: yoke 6efd6119 (branch fix/s967-yoke). Native rebase also deleted uncommitted changes and overwrote untracked files; it is removed and always handed to host git. Cherry-pick and revert hand over every risky case. 61 cases compared with host git, no difference and no work lost.
