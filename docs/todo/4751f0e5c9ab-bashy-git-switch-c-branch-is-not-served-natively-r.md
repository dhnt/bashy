---
id: 4751f0e5c9ab
kind: bug
title: bashy git switch -c BRANCH is not served natively ('retry with --external=true'); the next commit lands on the current branch
seq: 4960
status: done
priority: p0
labels:
    - git
reporter: claude-opus5.5
created: 2026-12-21T10:58:26.72231Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T11:41:17.434386Z
closed_by: claude-opus5.5
---

Seen 2026-12-21 on the new dev machine (installed bashy dev 2bac01c): 'bashy git switch -c review/X' printed 'git switch -c review/X is not served by the native git engine; retry with --external=true' and did not create or switch the branch. The agent's next 'git commit' therefore landed on main. Recovered with 'bashy git --external=true branch review/X <sha>', 'switch' and 'branch -f main origin/main'; nothing was pushed to main. git-switch(1) documents -c/--create <new-branch> [<start-point>] (and -C to reset). Expected: create the branch at HEAD (or start-point) and switch to it, natively, with a test against host git; while it is not served, the refusal should exit non-zero so a script stops before committing. Same class as the git parity story 3bbc62b7 (closed): a separate story, or a new acceptance line on a parity follow-up.

## Root cause verified (product defect)

Yoke's argv dispatcher registers checkout but has no switch handler. Bashy passes switch through to that dispatcher, so the branch creation code is never reached. In an isolated repository, installed Bashy 2bac01c returned exit 1 and left HEAD on main. The refusal already signals failure. Protect that behavior in the command test, and verify a successful switch moves the next commit to the requested branch. A script that ignores failed commands can still commit on the original branch.

## Delivery evidence

The supervisor accepted Yoke c5647255 and Bashy bfed19b7 (rebased to 5aef90b7). Gate vet, switch and checkout tests passed, with three green Yoke git package runs and all 26 Bashy TestGit cases passing. Outpost ef9e040f, Ycode 0c1093c7 and Bashy 22581afc carry both this change and the feedback test fix 67407d9a. All five standalone builds passed and mod drift reported 65 pins in sync.
