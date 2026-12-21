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

Sighting (2026-12-21, umbrella checkout): 'bashy git commit --allow-empty --dry-run -m x' failed with 'unknown flag: --dry-run'. Expected: as documented in git-commit(1), --dry-run creates no commit and prints what would be committed. Task: checking that a newly configured author identity is accepted without creating a commit. Unblocked by making a real commit; that does not replace the fix. Fix: serve commit --dry-run natively, with a test against host git. Belongs with the refused-git-form items of the git parity sprint.
