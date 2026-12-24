---
id: 8f54451ad1b1
kind: bug
title: bashy git commit ignores GIT_AUTHOR_NAME/GIT_AUTHOR_EMAIL, and its missing-identity error names no fix
seq: 5003
status: done
priority: p1
labels:
    - git
reporter: claude
created: 2026-12-21T19:11:51.752273Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:34.467401Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:44.257725Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still fails. A fix is written and unmerged, together with 15e80f9e7a9a: bashy branch fix/15e80f9e-git-commit-dry-run-identity (91e8eae1). Rebase, review, merge.

## Original

Sighting (2026-12-21, umbrella checkout, no user.name/user.email in any git config): 'bashy git commit -m ...' failed with only 'commit: author field is required'. Retried with GIT_AUTHOR_NAME, GIT_AUTHOR_EMAIL, GIT_COMMITTER_NAME and GIT_COMMITTER_EMAIL exported: same error. Host git accepts that environment (git-commit(1), ENVIRONMENT) and its missing-identity message names the config commands.

Root cause (product defect, bashy internal/agentos/git.go gitCommitCmd): the cobra commit command takes the identity only from --author-name/--author-email and -c user.*, then calls the typed yoke Commit, which falls back to git config. The environment is never read, and go-git's ErrMissingAuthor is returned as is.

Fix: read GIT_AUTHOR_NAME/GIT_AUTHOR_EMAIL after the explicit flags and before -c user.*; turn the missing-identity error into one that names 'bashy git config --global user.name/user.email' and the --author-* flags. Test against host git. Not covered by this fix: GIT_COMMITTER_* (the typed Commit has no committer option; the committer equals the author) and the pathspec form, which commits as a default identity when none is configured.
