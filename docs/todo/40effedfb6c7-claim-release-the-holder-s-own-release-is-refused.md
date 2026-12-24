---
id: 40effedfb6c7
kind: bug
title: 'claim release: the holder''s own release is refused as already held by itself'
seq: 5158
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T05:34:34.579044Z
---

Seen 2026-12-23. agy, holder of name:gate-host at epoch 22, ran `bashy claim release name:gate-host --epoch 22` and got "agy-0a51a929 already holds name:gate-host ... since 9:20PM, live". That is the answer to a take, not to a release. The claim stayed live, so the next sprint could not take the host. Two other sessions (codex and muse) reported the same on a pin-bump claim that day.
Cause not yet known. First check: whether the agent's command runner rewrites or splits the command so that "release" is read as a name to take, and whether the caller identity of the release differs from that of the take.
Effect: a finished job blocks a shared machine until the lease ends, and others must use --force.
Wanted: the holder can always release; a test takes and releases as an agy, a codex and a muse session; a refusal names the next command.
