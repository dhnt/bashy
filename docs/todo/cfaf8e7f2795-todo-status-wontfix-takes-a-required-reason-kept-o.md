---
id: cfaf8e7f2795
kind: enhancement
title: todo status wontfix takes a required reason, kept on the item
seq: 4704
status: done
priority: p2
labels:
    - todo
created: 2026-12-16T19:03:56.56531Z
closed: 2026-12-16T19:44:37.075683Z
---

Owner decision 2026-12-16, after a review of the sprint and todo states: keep every existing state and stored field (KISS); the one change is that a won't-fix carries a reason, so it is told apart from done and from an unexplained close. Owner's model: todo -> ready (story) -> in progress -> submitted -> done, or defer (which also means won't do if deferred for ever) -> ready.

Behaviour: `todo status ID wontfix --reason "TEXT"` requires the reason and appends it to the item's notes with who and when. Without --reason the command exits 2 and prints the command to run. Nothing else changes: no new status, no new field, existing items stay valid, and `todo status ID todo` still reopens a deferred item.

Non-goals: no stored submitted status, no split of defer and won't do, no new refusals on other status changes.

Also record the mapping of the owner's words to the status names as a short section in yoke docs/sprint-lifecycle.md (ready = in a sprint with status todo; in progress = assigned or doing; submitted = the thread entry; done = sprint accept; defer or won't do = wontfix).

Verification: tests for the refusal without a reason, the reason landing in the notes, and reopening to todo.
