---
id: a8190c85415b
kind: bug
title: Native git commit -m subject -m trailers loses the subject again
seq: 5056
status: todo
priority: p0
created: 2026-12-22T11:40:10.392727Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

Regression of 8b8219259947. Reproduced in a local scratch repository using installed 38f0fd4 with git commit -q -m probe -m TRAILERS -- a. Only the trailers survive. internal/agentos/git.go uses a scalar string for a repeatable flag. Test pathspec commits with two paragraphs including punctuation.
