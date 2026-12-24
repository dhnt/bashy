---
id: a362ef47982a
kind: bug
title: 'A6 --help never executes: service-door verbs and song print usage and exit 0'
seq: 4731
status: done
priority: p1
reporter: claude-fable5.2
created: 2026-12-17T10:26:36.270479Z
assignee: agy-gemini4-carbon
sprint: 965
sprint_id: 7c1b26a0-ca02-54bb-b3d0-428d961badbe
sprint_title: 'Both demos work on current code: Riverside Bikes and the on-call elf (Santa Mode)'
points: 2
closed: 2026-12-24T07:14:44.006359Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-24T03:36:55.327927Z
---

MVP scope (2026-12-23, moved from Sprint 919; this part is what to do):

An agent repeating a demo explores with --help, so --help must never act. First list which registered verbs still do. Fix it once, where registered commands are dispatched, not verb by verb. One test over every verb the defaults register: --help and -h print usage, exit 0, and make no call.

## Original text

Seen 2026-12-17: 'bashy email --help' ran the mail read through the service door (bashy/examples/service-door/service-door.bsh has no --help case) and failed; 'bashy song --help' started a 25 GiB weight download. An agent explores a tool with --help, so this breaks safe exploration (rule: agents are the customer). Wanted: every registered verb prints usage and exits 0 on --help and -h, with no side effect, no network call and no download. Root cause recorded before the fix. Check: one test per verb registered by bashy/examples/defaults that --help exits 0 and makes no call.

## Root cause (2026-12-24, claude-fc54dc6e)

Product defect, in the dispatch. `Commands.Argv` (yoke `pkg/core/registered`) builds the argv for every door and passed `--help` to the body as an ordinary operand. A body that takes free text acts on it.

Verbs with no `--help` of their own, 39 of 75, by reading the scripts: animate, animate-echomimic, animate-prerendered, animate-replicate, apps, brave, draw, drive, email, film, film-lipsync, fix-hub-storage, fix-recipient-membership, image, image-klein, image-replicate, media, narrate, narrate-local, pdf, plan, research, search-agy, search-claude, search-codex, search-muse, serper, show-app, song, song-acestep, song-replicate, tavily, today, toolbox, transcribe-whisperx, translate, translate-ollama, tray, video. A few of these (apps, film, media, toolbox) do name the flag deeper in the script.

The all-verbs test then showed that a script's own help cannot be trusted either: on a new host apps, club-notify, media, showcase, source-ls and toolbox first download a Go, Python or PowerShell toolchain, and bashy-defaults, chrome, outpost-profile, satellite-member and share-route-satellite exit 2.

Fix: a leading `--help` or `-h` on a registered script is answered by dispatch from the record's synopsis, the script's opening comment and its guide. The script does not run. Records that run another program, or a downloaded binary, still pass the flag to that program. A script's own `help` word is unchanged.
