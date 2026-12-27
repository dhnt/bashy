---
id: 04b1989b832b
kind: bug
title: Keep the standalone Terminal startup hint when PTY EOF arrives before Wait
seq: 1798146085
status: todo
priority: p2
created: 2026-12-26T10:32:26.87658Z
---

Adjacent to bf839d25e922, which covers the original 256 KiB replay query issue. After 8ef9323b557a the close reason is race free, but PTY EOF can still close the browser before Wait publishes an immediate-exit hint. Test and preserve the startup hint when the shell quits at launch, without delaying tab close.
