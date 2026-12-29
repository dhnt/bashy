---
id: 6b7a5e057c34
kind: bug
title: Outpost test TestFRPCommands fails now and then with EOF
seq: 1798146250
status: todo
priority: p3
created: 2026-12-29T11:48:13.593861Z
---

Seen once on 29 Dec in a run of 69 outpost packages at the same time (runtime_test.go:229, EOF); 40 of 40 passes alone on the old and the new pins, and the package has the same dependencies in both, so the pin change is not the cause. Likely cause, not proven: waitDial returns when the server's port opens, a moment before the client marks the tunnel as running; a connection in that moment is closed. Repair to try: repeat the echo until the deadline instead of using the first connection.
