---
id: 36b58b233188
kind: feature
title: S856-3 bashy ui TOOL [ARGS] --surface=terminal|web|mobile|desktop
seq: 4247
status: done
priority: p1
created: 2026-12-13T09:32:50.313744Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T19:38:39.701231Z
closed_by: claude-fable5.2-s856
---

One verb: runs the tool with --json, generates the view (S856-2) and renders it. terminal: plain text and ANSI tables, no new dependency. web: one generic page on bashy/examples/desk/kit. mobile: the same page, narrow. desktop: the web page in bashy-tray window. coreutils is not changed. A tool without --json fails with exit 2 and names the fix. The flag is --surface (approved term), with terminal and web added to its values. Depends on S856-2. Spec: docs/plan-faces-and-promotion-2026-12.md.

Owner 2026-12-13: if the tool has a default UI for the asked surface, return that; generate on the fly only for a surface with no UI. Order: the person's shaped view, the tool's own UI for that surface, the generated view. A tool declares its per-surface UI as data (the command record's ui field today; a per-surface map where needed). Test: today returns its own card and page, never a generated one; a tool with a web UI but no terminal UI gets its own page on web and a generated view on terminal.
