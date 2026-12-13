---
id: d16a3796db5f
kind: feature
title: S856-5 Shaped view override per tool, with undo
seq: 4249
status: done
priority: p2
created: 2026-12-13T09:32:51.375733Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T20:00:13.806217Z
closed_by: claude-fable5.2-s856
---

The generated view is the default; a person's shaped view for a tool overrides it, stored per person the way show-app views are, changed through bashy shape and restored by shape undo. Existing hand-built faces (today, sprint board) stay. Test: an override survives a rerun; undo restores the default. Depends on S856-3. Spec: docs/plan-faces-and-promotion-2026-12.md.
