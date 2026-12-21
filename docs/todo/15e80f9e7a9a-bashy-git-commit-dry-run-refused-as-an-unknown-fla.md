---
id: 15e80f9e7a9a
kind: bug
title: bashy git commit --dry-run refused as an unknown flag (refused legitimate flag)
seq: 5002
status: todo
priority: p0
labels:
    - git
reporter: claude
created: 2026-12-21T19:06:57.345201Z
---

Sighting (2026-12-21, umbrella checkout): 'bashy git commit --allow-empty --dry-run -m x' failed with 'unknown flag: --dry-run'. Expected: as documented in git-commit(1), --dry-run creates no commit and prints what would be committed. Task: checking that a newly configured author identity is accepted without creating a commit. Unblocked by making a real commit; that does not replace the fix.

Root cause (product defect, bashy internal/agentos/git.go gitCommitCmd): bashy git commit is a cobra command with a closed flag list, and --dry-run was never on it; the form never reaches the yoke engine.

Fix: --dry-run prints the engine's long status over the whole tree (header 'Initial commit' before the first commit) and exits 1 when nothing is staged, compared with host git case by case in a test. With -a, --amend or paths host git reports a different index or parent; those forms are declined with the command to use.
