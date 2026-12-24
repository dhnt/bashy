---
id: 43eec872b99f
kind: feature
title: A running session accepts one keyboard controller
seq: 4991
status: done
priority: p1
labels:
    - agentpty
created: 2026-12-21T18:37:59.734358Z
assignee: muse-wonder
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: AgentPTY — Runtime terminal attachment, human intervention and remote browser access
points: 5
closed: 2026-12-24T00:48:01.767821Z
closed_by: muse-wonder
submitted_by: muse-wonder
submitted: 2026-12-23T21:20:01.951038Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

A running session accepts ONE keyboard controller over its existing control channel (yoke pkg/agentpty/control.go and hold.go). No new socket, service or dependency.
- Raw keys from the controller reach the terminal exactly as typed, in order.
- They feed the same typing hold as local keys, so an injected message or a late Enter never lands in the controller's half-typed line or open form; held messages arrive after release.
- A second controller is refused, with who holds it and how to ask for it. The person at the session's own keyboard takes control back just by typing. Control ends on release, disconnect or loss of the client; keys still in flight are dropped.
- Taking or losing control never ends, restarts or resizes away the program. Watchdogs keep running.
- The session's card says it supports this. A session started by an older bashy is refused with the fix (restart it), and steer still works on it.
Tests on a real pseudo-terminal: two clients competing, client killed mid-line, local reclaim, a steer held during control and delivered after.
Cut: control modes, grants, expiry, controller resize.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 2. Default to watch. Separate authorized instructions from exclusive raw input and resize. Support explicit handoff, local reclaim and release on disconnect. Hold automated input during control without bypassing approval gates. Test simultaneous clients, controller loss, stale input, queued automation and uninterrupted watchdogs.
