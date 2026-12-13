---
id: 8d24293371dd
kind: spike
title: S856-1 Prove an inline card renders in Claude desktop and ChatGPT
seq: 4245
status: todo
priority: p1
created: 2026-12-13T09:32:49.249228Z
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
---

Closes todo a6bf3dddfb40: so far every client showed only the link fallback. Serve the existing mcpcard card from a stdio server (Claude desktop) and the site-mode HTTPS endpoint (ChatGPT) and record what each shows. If neither renders it, stories 4 waits and the sprint ships terminal and web only. Evidence: one record per client with the client version. Spec: docs/plan-faces-and-promotion-2026-12.md.
