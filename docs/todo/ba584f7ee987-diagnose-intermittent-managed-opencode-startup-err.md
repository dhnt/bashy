---
id: ba584f7ee987
kind: bug
title: Diagnose intermittent managed OpenCode startup error before the first prompt
seq: 4934
status: todo
priority: p1
created: 2026-12-20T11:40:21.628234Z
---

2026-12-20, claude-fable5.2: likely cause found on the dev box. A background opencode server of another version (2.4.1, started from the system package manager's install with 'opencode serve --service' five days earlier) was still running and registered in opencode's shared state file ($HOME/.local/state/opencode/service.json: version 2.4.1, a local URL, a pid). bashy's managed opencode is 1.18.35 and uses the same state directory, so it attaches to that server and gets 'Unexpected server error'. This fits the launches with isolated or empty data reaching the prompt. I stopped the old server (it removed its state file on exit). Not yet confirmed by a clean 'bashy opencode' start. If confirmed, the product fix is for bashy to give its managed opencode its own state directory, or to detect a registered server of another version and say so with the command that stops it.
