---
id: 6cbf17e1ec87
kind: bug
title: 'identity line: a session is listed as started by itself, and mb send shows a UUID instead of its name'
seq: 5146
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T02:23:23.392561Z
---

Seen while reviewing Sprint 970 (yoke 030bd94d), in an attended session started by the owner with `bashy claude`:

1. The identity line reads "started by person:dhnt:agent/UUID", where UUID is the session itself. The shell card of the same session says "started by owner:NAME", which is right. `bashy chat sessions` shows the same wrong starter today, so the cause is in how the session card records its principal, not in Sprint 970.
2. `bashy mb send` from a session with an instance claim shows the sender as "instance/UUID"; `bashy chat steer` from the same session shows its name.

Expected: both verbs and `chat sessions` show the session's name and "started by owner:NAME". An agent is never listed as a person. The address stays usable for a reply.
