---
id: cd854f04682b
kind: bug
title: 'outpost ssh: a client can hang after the remote command has finished; relay fallback moved 0 bytes of a 3.7 GB copy in 8 minutes'
seq: 4939
status: todo
priority: p1
labels:
    - outpost
reporter: claude-fable5.2
created: 2026-12-20T21:11:03.176772Z
---

Seen 2026-12-20 from the dev box to the gate host (Windows host, commands run inside its Linux VM). 1. Several 'bashy outpost ssh HOST -- CMD' clients never returned although the remote command had finished and written its output file; one stayed alive after the remote VM had been shut down. Eight such clients had to be killed by hand. 2. With mesh-direct refused (handshake 403) the client fell back to the hosted relay for a bulk copy on the same LAN; nothing arrived in 8 minutes. Plain ssh to the host's local name moved the same data at the link's full rate. 3. A quoted remote command passes through the Windows-side shell first, which expands $var before the Linux shell sees it; a loop over 'podman rmi "$ref"' ran 336 times with an empty name. Wanted: the client exits when the remote session ends; a bulk transfer on a LAN never goes through the relay without saying so; and a documented way to pass a script verbatim.
