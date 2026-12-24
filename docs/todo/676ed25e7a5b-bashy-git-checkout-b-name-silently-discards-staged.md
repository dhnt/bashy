---
id: 676ed25e7a5b
kind: bug
title: bashy git checkout -b NAME silently discards staged changes (data loss)
seq: 5165
status: todo
priority: p0
labels:
    - git
created: 2026-12-24T05:56:55.386167Z
sprint: 972
sprint_id: f06c6c92-db3b-5615-aabe-6278402c4fab
sprint_title: 'Shopify Shell and Pi: comparison published, both connected in examples, two shaping gaps closed'
---

Observed on bashy main 9de61f1, 2026-12-23. With a modified tracked file and a new file both staged, 'git checkout -b x' prints 'Switched to branch' and exits 0, but the modified file is back at HEAD and the new file is deleted from the working tree and the index. Host git keeps both. 'bashy git switch -c x' also keeps both. With unstaged changes, 'checkout -b' refuses ('worktree contains unstaged changes'), where git carries them over. Reproduce: init, commit f=one; echo two >> f; echo new > g; git add f g; git checkout -b x; cat f g. Expected: creating a branch at HEAD never touches the index or the working tree. Fix with a test for staged, unstaged and untracked changes, for -b and -B. Until fixed, git switch -c is the safe spelling.
