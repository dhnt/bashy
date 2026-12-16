---
id: 521cfc8c705c
kind: task
title: 'S898.2d gateway steward ping: a flag never takes an option-looking value; empty priority refused; audit proven before post'
seq: 4633
status: done
priority: p1
created: 2026-12-16T04:27:17.599143Z
assignee: claude-opus5.5-s562
sprint: 898
sprint_id: 252bba6b-f15e-5bf1-87b2-265f53eb69d7
sprint_title: 'The assistant seat from a phone: steer stewards through the gateway'
closed: 2026-12-16T06:35:48.198951Z
closed_by: claude-fable5.2
---

Codex P1 on 4cb8360b (/private/tmp/s898-review/codex-review-4cb8360b.md #1): 'steward ping --body --priority=interrupt' posts '--priority=interrupt' as the body; '--priority=' accepted. Fix on top: refuse a separate value starting with '-' and an empty explicit priority; conductor tests assert no child and no post; plus assert the audit event precedes the post (review note).
