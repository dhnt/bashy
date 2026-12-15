---
id: 2e219f5567cd
kind: bug
title: tool verify reports a managed tool as not installed
seq: 4575
status: todo
priority: p1
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T21:44:18.904123Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
---

Found 2026-12-15 on the Windows host while preparing it to serve workers (S896.2, 9e0ad5cd).

What happens: 'bashy tool verify' prints 'not installed: codex is not on PATH' for codex, claude, agy, muse and opencode. Each of these has a managed install in its tool definition, and bashy fetches the pinned, checksummed build itself on first launch. 'bashy agent verify --live NAME' on the same host launched all five with nothing installed by hand. After that, 'tool verify' still says not installed.

Effect: an agent reading the check concludes a separate install is needed. The assistant told the owner so; the owner corrected it (bashy is all you need).

Expected: for a managed tool the check reports the managed install (cached or to be fetched on first launch), not PATH. The error names the fix as a bashy command.

Corrected finding for S896.2: on the Windows host all five tools are installed through bashy. What remains is a sign-in each: codex unauthorized, claude not logged in, agy authentication required, muse missing credentials, opencode a provider error not yet read. gh is present and not signed in. An invalid 20-byte codex config stub from November stopped codex from starting; it was set aside under a dated name.

Also seen there: the bashy on that host is older than the dev box build (no codex-gpt6.3-astra binding, 'bashy codex' and 'bashy update' report command not found).
