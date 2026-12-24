---
id: a8190c85415b
kind: bug
title: Native git commit -m subject -m trailers loses the subject again
seq: 5056
status: done
priority: p0
created: 2026-12-22T11:40:10.392727Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:32.938817Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:43.969692Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: the subject is still lost. A fix is written and unmerged: bashy branch review/s952-commit-paragraphs (b2dea22a). Rebase, review, merge.

## Original

Regression of 8b8219259947. Reproduced in a local scratch repository using installed 38f0fd4 with git commit -q -m probe -m TRAILERS -- a. Only the trailers survive. internal/agentos/git.go uses a scalar string for a repeatable flag. Test pathspec commits with two paragraphs including punctuation.
