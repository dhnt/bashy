---
id: 8f54451ad1b1
kind: bug
title: bashy git commit ignores GIT_AUTHOR_NAME/GIT_AUTHOR_EMAIL, and its missing-identity error names no fix
seq: 5003
status: todo
priority: p0
labels:
    - git
reporter: claude
created: 2026-12-21T19:11:51.752273Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic (first, before the certification freeze), then bashy git parity 2'
---

Sighting (2026-12-21, umbrella checkout, no user.name/user.email in any git config): 'bashy git commit -m ...' failed with only 'commit: author field is required'. Retried with GIT_AUTHOR_NAME, GIT_AUTHOR_EMAIL, GIT_COMMITTER_NAME and GIT_COMMITTER_EMAIL exported: same error. Host git accepts that environment (git-commit(1), ENVIRONMENT) and its missing-identity message names the config commands.

Root cause (product defect, bashy internal/agentos/git.go gitCommitCmd): the cobra commit command takes the identity only from --author-name/--author-email and -c user.*, then calls the typed yoke Commit, which falls back to git config. The environment is never read, and go-git's ErrMissingAuthor is returned as is.

Fix: read GIT_AUTHOR_NAME/GIT_AUTHOR_EMAIL after the explicit flags and before -c user.*; turn the missing-identity error into one that names 'bashy git config --global user.name/user.email' and the --author-* flags. Test against host git. Not covered by this fix: GIT_COMMITTER_* (the typed Commit has no committer option; the committer equals the author) and the pathspec form, which commits as a default identity when none is configured.
