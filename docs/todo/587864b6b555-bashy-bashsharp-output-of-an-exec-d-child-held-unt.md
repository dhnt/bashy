---
id: 587864b6b555
kind: bug
title: 'bashy --bashsharp: output of an exec''d child held until exit when not on a terminal'
seq: 4923
status: todo
priority: p2
labels:
    - bashsharp
reporter: claude-opus5.5
created: 2026-12-20T02:46:07.17356Z
workaround: run the built binary directly (e.g. ~/.cache/bashy/drop/drop serve)
---

Seen 2026-12-19 with examples/drop: `bashy --bashsharp drop.bsh serve > out 2> err` started from a non-terminal background shell (Claude Code background task, stdin /dev/null). The script ends in `exec "$bin" "$@"`. The server ran and answered on :8099, but out and err stayed empty (0 bytes) until the process was killed; then the output appeared. Running the same binary directly with the same redirects wrote both files at once, so the Go program is not buffering. A long-running server started through a Bash# command therefore never shows its ready line (URL, code) to an agent. An earlier run started as `( bashy --bashsharp drop.bsh serve ... > out 2> err & )` from an interactive bash did print at once, so the trigger is probably how bashy handles exec when stdin is not a terminal. Root cause not yet investigated.
