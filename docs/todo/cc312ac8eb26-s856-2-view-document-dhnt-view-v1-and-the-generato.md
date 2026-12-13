---
id: cc312ac8eb26
kind: feature
title: S856-2 View document dhnt.view/v1 and the generator from a JSON result
seq: 4246
status: done
priority: p1
created: 2026-12-13T09:32:49.78197Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T19:38:27.41172Z
closed_by: claude-fable5.2-s856
---

Grow bashy/internal/mcpcard Card into a small fixed catalog: fields, table, list, text, diff, actions. Data only, no markup; shape kept close to A2UI. Generator rules: an object becomes fields, a list of records a table, a list of values a list, nested objects sections. No per-tool code. Unit test per rule, and for the --json envelope in coreutils/pkg/weavecli/envelope.go. Spec: docs/plan-faces-and-promotion-2026-12.md.
