---
id: 7d2ee7f00ab5
kind: bug
title: native git diff HEAD prints nothing and exits 0 on a changed file
seq: 5139
status: done
priority: p0
labels:
    - git
reporter: claude-fc54dc6e
created: 2026-12-24T00:31:35.257189Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
closed: 2026-12-24T03:01:12.632992Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T02:58:48.078629Z
---

Seen 2026-12-24 while a review agent read a change through bashy's native git. In a repository with one commit and one modified tracked file:

| Command | Native engine | Host git |
|---|---|---|
| `git diff HEAD` | nothing, exit 0 | 15 lines |
| `git diff HEAD`, change staged | nothing, exit 0 | 15 lines |
| `git diff` | 15 lines | 15 lines |
| `git diff --stat HEAD` | correct | correct |
| `git diff HEAD -- a.go` | refused, names `--external=true` | 15 lines |

Why p0: the empty answer is silent. A reviewer or a gate that reads `git diff HEAD` sees a clean tree and approves unread work.

Wanted: `git diff HEAD` (and any other single commit) prints the difference to the working tree, staged and unstaged, with or without a path. Whatever the engine cannot do is refused, never answered with nothing. Unblocked meanwhile with `--external=true`.

Repeat: `git init`, commit a file, change it, run `git diff HEAD`.
