---
id: a362ef47982a
kind: bug
title: 'A6 --help never executes: service-door verbs and song print usage and exit 0'
seq: 4731
status: todo
priority: p1
reporter: claude-fable5.2
created: 2026-12-17T10:26:36.270479Z
sprint: 965
sprint_id: 7c1b26a0-ca02-54bb-b3d0-428d961badbe
sprint_title: 'Both demos work on current code: Riverside Bikes and the on-call elf (Santa Mode)'
points: 2
---

MVP scope (2026-12-23, moved from Sprint 919; this part is what to do):

An agent repeating a demo explores with --help, so --help must never act. First list which registered verbs still do. Fix it once, where registered commands are dispatched, not verb by verb. One test over every verb the defaults register: --help and -h print usage, exit 0, and make no call.

## Original text

Seen 2026-12-17: 'bashy email --help' ran the mail read through the service door (bashy/examples/service-door/service-door.bsh has no --help case) and failed; 'bashy song --help' started a 25 GiB weight download. An agent explores a tool with --help, so this breaks safe exploration (rule: agents are the customer). Wanted: every registered verb prints usage and exits 0 on --help and -h, with no side effect, no network call and no download. Root cause recorded before the fix. Check: one test per verb registered by bashy/examples/defaults that --help exits 0 and makes no call.
