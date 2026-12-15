---
id: 9e0ad5cda6b6
kind: spike
title: 'S896.2: confirm or refute the four known limits (serving host only Codex on macOS, setup by hand, who approves, choosing by operating system) and file each real gap with evidence; build nothing'
seq: 4558
status: todo
priority: p1
labels:
    - remote-worker
reporter: owner
created: 2026-12-15T20:12:40.622905Z
sprint: 896
sprint_id: ec9201fe-5c7f-5ee4-82e2-420943720d6e
sprint_title: Test the cross-outpost worker in a startup setup
---

Spec: docs/plan-remote-agent-worker.md, story S2. Existing design: docs/design-fleet-dispatch.md, section 'Sprint 872: leases across outposts in a circle'. Existing test: TestGatewayAgentRendezvousCircle.

Observed 2026-12-15 (assistant seat, read-only probe of the owner's Windows host through the outpost shell): a fifth limit, before any of the four. No agent tool is installed there. In the native shell, bashy resolves none of codex, claude, agy, muse or opencode (commands show: not-found), though bashy agent list shows the bindings; gh is present and not signed in. Inside its Linux subsystem bashy, go and git are present; none of the five agent tools and no gh. So a worker cannot start on that host today whatever the lease machinery allows. Needed, in order: install the tools (an agent can, no credential involved), then the owner signs each vendor tool in once (a credential, the owner's step), then the serving-host limit is checked for Windows and Linux. Ask the owner for the fewest sign-ins that unblock the first real run: one worker tool and gh.
