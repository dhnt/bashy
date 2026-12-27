---
id: a31ccdc0e5e0
kind: bug
title: 'Windows: six callers read git status directly and can see an executable flag that Windows does not keep'
seq: 1798146126
status: todo
priority: p2
labels:
    - windows
    - git
created: 2026-12-27T03:04:22.192764Z
---

yoke c6d58b5e fixed bashy src: it asked go-git for the status directly and so called executable example files changed on Windows. Six other callers in pkg/shape, pkg/weave and pkg/webconsole still call wt.Status() directly. Check each on Windows: does an unchanged executable file count as changed, and what does the command then refuse or do? Use the same status helper as bashy src where it does. Test on Windows first, red before the fix.
