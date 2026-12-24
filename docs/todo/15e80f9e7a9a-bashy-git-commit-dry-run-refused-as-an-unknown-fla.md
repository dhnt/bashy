---
id: 15e80f9e7a9a
kind: bug
title: bashy git commit --dry-run refused as an unknown flag (refused legitimate flag)
seq: 5002
status: done
priority: p1
labels:
    - git
reporter: claude
created: 2026-12-21T19:06:57.345201Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:36.013338Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:44.543062Z
---

MVP: same branch and commit as 8f54451ad1b1 (91e8eae1).

## Original

Sighting (2026-12-21, umbrella checkout): 'bashy git commit --allow-empty --dry-run -m x' failed with 'unknown flag: --dry-run'. Expected: as documented in git-commit(1), --dry-run creates no commit and prints what would be committed. Task: checking that a newly configured author identity is accepted without creating a commit. Unblocked by making a real commit; that does not replace the fix.

Root cause (product defect, bashy internal/agentos/git.go gitCommitCmd): bashy git commit is a cobra command with a closed flag list, and --dry-run was never on it; the form never reaches the yoke engine.

Fix: --dry-run prints the engine's long status over the whole tree (header 'Initial commit' before the first commit) and exits 1 when nothing is staged, compared with host git case by case in a test. With -a, --amend or paths host git reports a different index or parent; those forms are declined with the command to use.
