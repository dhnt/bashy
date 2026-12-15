---
id: 15cc0c424c87
kind: bug
title: assistant seat held by a vendor session lapses after the idle limit although the session keeps running commands
seq: 4503
status: todo
priority: p1
labels:
    - chain
reporter: claude-fable5.2
created: 2026-12-15T18:36:31.383307Z
---

Seen 2026-12-15, build 8c45b64. bashy team take assistant from a vendor session (ad hoc instance) at 17:20 UTC gave an expiry of 17:50. The session ran bashy commands continuously for the next hour; the expiry never moved and at 18:36 the seat was back with the stored holder. The help says '30m since takeover or last session heartbeat', and the plan (docs/plan-assistant-seat-takeover.md, point 3) says the seat returns when the session stops answering. Likely cause, not confirmed: the ad hoc instance card is only stamped at takeover, so there is no later heartbeat to extend from. Workaround used: take with --idle 8h. Expected: any bashy command from the holding session counts as a heartbeat.
