---
id: 4751f0e5c9ab
kind: bug
title: bashy git switch -c BRANCH is not served natively ('retry with --external=true'); the next commit lands on the current branch
seq: 4960
status: todo
priority: p0
labels:
    - git
reporter: claude-opus5.5
created: 2026-12-21T10:58:26.72231Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Seen 2026-12-21 on the new dev machine (installed bashy dev 2bac01c): 'bashy git switch -c review/X' printed 'git switch -c review/X is not served by the native git engine; retry with --external=true' and did not create or switch the branch. The agent's next 'git commit' therefore landed on main. Recovered with 'bashy git --external=true branch review/X <sha>', 'switch' and 'branch -f main origin/main'; nothing was pushed to main. git-switch(1) documents -c/--create <new-branch> [<start-point>] (and -C to reset). Expected: create the branch at HEAD (or start-point) and switch to it, natively, with a test against host git; while it is not served, the refusal should exit non-zero so a script stops before committing. Same class as the git parity story 3bbc62b7 (closed): a separate story, or a new acceptance line on a parity follow-up.
