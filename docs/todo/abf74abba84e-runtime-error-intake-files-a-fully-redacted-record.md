---
id: abf74abba84e
kind: bug
title: runtime-error intake files a fully redacted record into the current repo's docs/todo for a mistyped command
seq: 4499
status: todo
priority: p2
labels:
    - feedback
reporter: claude-fable5.2
created: 2026-12-15T17:53:21.531809Z
---

Seen three times on 2026-12-15: a mistyped bashy sprint subcommand (a usage error, exit 2) left an untracked docs/todo/fb-*.md inside the bashy submodule checkout. The request text was redacted word by word ('bashy sprint: <redacted> <redacted> ... status <redacted>'), so the record cannot be triaged, and an untracked file there blocks sprint end for whoever shares the checkout. Expected: a usage error is not a runtime finding (the flag-wish log already counts those), and a record goes to the host intake, not the working tree of whatever repo the command ran in.
