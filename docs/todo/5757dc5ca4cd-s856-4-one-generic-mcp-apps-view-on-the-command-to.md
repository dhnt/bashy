---
id: 5757dc5ca4cd
kind: feature
title: S856-4 One generic MCP Apps view on the command tool
seq: 4248
status: done
priority: p2
created: 2026-12-13T09:32:50.844598Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T19:51:53.57328Z
closed_by: claude-fable5.2-s856
---

One ui://bashy/view resource attached to the generic command tool in yoke/mcp/direct.go; it reads the view document from structuredContent, and the text content carries the terminal rendering as the fallback. One resource for all tools, so the tool list does not grow. Standard ui/ messages only. Depends on S856-1 passing and S856-2. Spec: docs/plan-faces-and-promotion-2026-12.md.

Owner 2026-12-13: a tool that already binds its own view (ui://bashy/NAME) keeps it; the generic view is used only where the tool has none.
