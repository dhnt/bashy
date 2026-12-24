---
id: a55c90fb4bbb
kind: feature
title: 'todo done: accept -m/--message with the closing reason'
seq: 5197
status: todo
priority: p3
reporter: claude-44adbcd5
created: 2026-12-24T09:21:40.667661Z
---

Wish, first sighting 2026-12-24. An agent (agy) typed: bashy todo done ID -m "..." and got "unknown flag".
Expected: the item is closed and the text is kept on it as the closing reason.
Task: closing three fixed test todos with their root cause in Sprint 973.
Today the reason needs a separate `bashy todo edit ID --note -`, which replaces the whole note.
Not to be built on one sighting; add further sightings here.
The automatic report did not record the flag or the command (see 8b2f9be8755f).
