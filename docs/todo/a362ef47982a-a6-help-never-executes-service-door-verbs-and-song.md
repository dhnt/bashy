---
id: a362ef47982a
kind: bug
title: 'A6 --help never executes: service-door verbs and song print usage and exit 0'
seq: 4731
status: todo
priority: p0
reporter: claude-fable5.2
created: 2026-12-17T10:26:36.270479Z
sprint: 919
sprint_id: 158c92b9-fb5c-5895-850a-636abc441cd2
sprint_title: 'Everyday users A: consolidate and verify what ships'
---

Seen 2026-12-17: 'bashy email --help' ran the mail read through the service door (bashy/examples/service-door/service-door.bsh has no --help case) and failed; 'bashy song --help' started a 25 GiB weight download. An agent explores a tool with --help, so this breaks safe exploration (rule: agents are the customer). Wanted: every registered verb prints usage and exits 0 on --help and -h, with no side effect, no network call and no download. Root cause recorded before the fix. Check: one test per verb registered by bashy/examples/defaults that --help exits 0 and makes no call.
