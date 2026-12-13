---
id: 903a1e8831d1
kind: bug
title: agentlaunch codex preflight refuses a dangling control symlink that codex itself tolerates; shape delegate errors drop the envelope message
seq: 4297
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-13T15:12:44.513721Z
---

Seen 12-13 on the dev box (S849 G4). yoke pkg/agentlaunch/codex_socket.go refuses every codex delegate when $CODEX_HOME/app-server-control/app-server-control.sock dangles (the daemon's tmp runtime dir is gone and no app-server runs), while codex exec runs fine in that state. Its fix line ('stop the stale daemon') has no daemon to stop. yoke pkg/shape/delegate.go BashyDelegate then drops the envelope error, so shape wish printed only 'delegate: agent codex:gpt6.2-sol exited 2'. Root cause: venue (dangling link after tmp cleanup); product gaps: the preflight should name the runnable fix (remove the dangling link when nothing holds it) and the shape delegate error must carry error.message. Venue fixed by removing the link.
