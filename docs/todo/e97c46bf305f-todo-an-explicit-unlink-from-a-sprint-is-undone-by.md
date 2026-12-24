---
id: e97c46bf305f
kind: bug
title: 'todo: an explicit unlink from a sprint is undone by a sprint number quoted in the text'
seq: 5154
status: todo
priority: p3
reporter: claude-44adbcd5
created: 2026-12-24T04:15:24.745514Z
---

Seen 2026-12-23. A report filed with --no-sprint quoted an error message naming a sprint by number. `todo edit ID --sprint 0` answered "edited" and changed nothing: on every read, sprintFromBody (yoke pkg/issue/issue.go) links an item with no sprint field to the first sprint marker in its text. The report was then counted as an open story and `sprint end` refused a finished sprint. Only rewording the text freed it.
Wanted: --no-sprint and --sprint 0 are remembered and win over the text; or drop the guess, made for eight old items, once those carry the field. One test: an unlinked item whose text quotes a sprint number belongs to no sprint.
