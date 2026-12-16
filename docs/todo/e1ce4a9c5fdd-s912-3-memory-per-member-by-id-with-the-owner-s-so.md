---
id: e1ce4a9c5fdd
kind: story
title: S912.3 Memory per member by id, with the owner's soft clear and its undo
seq: 4681
status: done
priority: p1
labels:
    - roster
reporter: claude-fable5.2
created: 2026-12-16T12:05:27.602933Z
assignee: pool-qwjlzig5eybyso7t
sprint: 912
sprint_id: 5b9ca285-6e4d-540c-9700-93a816dc0f11
sprint_title: A fixed roster of named team members, and rooms that answer
closed: 2026-12-16T13:35:06.412116Z
closed_by: pool-qwjlzig5eybyso7t
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:06:10.698691Z
prepared_digest: sha256:706a40c592a286bdb8f26e79e2760622fb05326b768eaf1b0a3cce979628daf0
submitted_by: pool-qwjlzig5eybyso7t
submitted: 2026-12-16T13:33:08.220662Z
---

See docs/plan-team-roster-and-rooms.md, story S3, with its inventory and design.

pool-qwjlzig5eybyso7t rejected story e1ce4a9c: Independent review found that recall, clear and undo failed with not_found before the first note. Treat an unwritten member in an existing database as empty and test each operation.
