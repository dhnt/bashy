---
id: 03e0c40b86d6
kind: bug
title: 'S878.2: bashy chat session records, logs and control sockets follow BASHY_HOME'
seq: 4467
status: assigned
priority: p2
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T08:11:46.15135Z
assignee: pool-rbstqtsjyaolh3rf
sprint: 878
sprint_id: 795e2fc0-3d9a-56ed-b9b2-d1ec50cacb46
sprint_title: 'Fleet pool: clean handback from a leased manager; chat session files follow BASHY_HOME'
---

Spec: docs/design-fleet-dispatch.md, section 'Sprint 878'. Found 2026-12-14 while testing the pool in an isolated BASHY_HOME: the session capture logs of that run were written under the login home's sessions/logs, not the isolated home. Cause: yoke pkg/chat/sessions.go bashyPath builds every path from os.UserHomeDir() and never reads BASHY_HOME, so session records, logs and ctl sockets all ignore it.

Wanted: those paths resolve under BASHY_HOME when it is set, through the existing home helper (yoke pkg/src/home or the one pkg/chat already uses elsewhere), no new mechanism. Unset: nothing moves. Keep the ctl socket path short enough for a unix socket address (about 104 bytes); if a long BASHY_HOME would exceed it, fail with an error that names the fix rather than degrade in silence. Readers of the same files (chat list, steer, tail, prune, the pool's log reader in pkg/resources) must agree with the writer.

Acceptance: a test that sets BASHY_HOME to a temp dir and shows the session record, log and socket under it, failing before the change; existing chat tests stay green.

Out of scope: moving existing files, any other home-relative path outside pkg/chat sessions, pin bumps, any release.
