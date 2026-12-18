---
id: 1d5d995f4a4a
kind: task
title: 'Hard-stop follow-up: retry after partial returns, multi-repo pins and failure grouping'
seq: 4821
status: todo
reporter: instance/0e718929-249b-462a-bb9e-08865f4b85c7
created: 2026-12-18T21:54:52.104052Z
parent: a0fcfbfda348
depth: 1
---

S929.5 review: a partial write can lose the returned list on retry. Exercise published multi-repo returns including parent pins. Check a hung worker and non-Go and nested failures. Recheck single wake delivery across interrupted close.
