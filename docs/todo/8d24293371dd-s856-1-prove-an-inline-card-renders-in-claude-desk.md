---
id: 8d24293371dd
kind: spike
title: Prove an inline card renders in Claude desktop and ChatGPT
seq: 4245
status: todo
priority: p1
created: 2026-12-13T09:32:49.249228Z
---

Closes todo a6bf3dddfb40: so far every client showed only the link fallback. Serve the existing mcpcard card from a stdio server (Claude desktop) and the site-mode HTTPS endpoint (ChatGPT) and record what each shows. If neither renders it, stories 4 waits and the sprint ships terminal and web only. Evidence: one record per client with the client version. Spec: docs/plan-faces-and-promotion-2026-12.md.

Carried out of Sprint 856 on 2026-12-13 at the owner's call to close the sprint; the sprint's acceptance made the desktop face conditional on this item. State: the generic MCP view (ui://bashy/view) ships and the view document travels in the tool result's `_meta["dhnt.view/v1"]`. Claude desktop (app version 19.9903.1) has the bashy stdio server configured on the dev box and ran `sprint board --json` through it; what it draws for a small result (a card or text only) was not recorded. ChatGPT not tried. The dependable face meanwhile is the hub page. Remaining: one record per client with its version, taken with `claim list --json` and `today`.
