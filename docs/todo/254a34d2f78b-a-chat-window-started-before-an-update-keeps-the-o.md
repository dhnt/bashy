---
id: 254a34d2f78b
kind: bug
title: A chat window started before an update keeps the old behaviour and does not say so
seq: 5172
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T07:20:24.685816Z
---

Seen 2026-12-23: the owner's messages were still cut off after the fix for d1d24fe22ca5 (hold agent messages while the person types) was installed. The window had been started before the fix. A running `bashy chat -i` keeps the program it was started with, so installing a new bashy changes nothing for it.

Wanted, smallest form:
- `bashy chat sessions` marks a session whose chat program is older than the installed one.
- The window tells its person once, between lines and never inside a half-typed line, that an update is installed and how to resume the same conversation.
- A sender whose steer goes to such a session gets the same note, so it can use board mail (`bashy mb`) instead.

Check: start a session, replace the installed chat program, see the mark in `chat sessions` and one note; a session on the current program shows neither.
