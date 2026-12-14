---
id: 9f08a2cea2c7
kind: task
title: 'bashy git commit refuses -F (file/stdin message) and a multi-path pathspec: ''git commit -q -F - -- a b c'' (seen 12-12; -F sighted 14 times on this host)'
seq: 4218
status: done
priority: p0
labels:
    - git
created: 2026-12-13T03:23:50.419217Z
closed: 2026-12-14T04:49:13.466338Z
---

Agent wrote: git commit -q -F - -- <10 paths> and git commit -q -m MSG -- <10 paths>. Expected per git-commit(1): -F <file> reads the message from a file or stdin (-), and <pathspec>... commits only those paths. Got: 'unknown shorthand flag: F' and 'accepts at most 1 arg(s), received 10'. Task: pathspec commit in the shared umbrella checkout (CLAUDE.md requires pathspec commits). Also refused: git show --stat --format= HEAD. Related: 8b8219259947 (-m join), 9864d15b (status pathspec), story 850/2c557003917d.
