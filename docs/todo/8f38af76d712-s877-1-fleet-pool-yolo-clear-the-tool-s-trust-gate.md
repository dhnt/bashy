---
id: 8f38af76d712
kind: feature
title: 'S877.1: fleet pool yolo: clear the tool''s trust gate with --yolo or settings yolo:true; fail loudly without it'
seq: 4465
status: done
priority: p1
labels:
    - fleet
reporter: owner
created: 2026-12-15T06:04:24.465251Z
assignee: pool-ywlgjoqwgaps6sua
sprint: 877
sprint_id: 71c88c04-7d14-5ec7-8f80-09c5ea361158
sprint_title: 'Fleet pool: yolo clears a tool''s trust prompt for leased sessions'
closed: 2026-12-15T06:15:29.38376Z
closed_by: claude-fable5.2
---

Spec: docs/design-fleet-dispatch.md, section 'Pool sessions and a tool's trust prompt (yolo)'. Supersedes gap 1 of todo 6eca723ea504.

Repo: yoke (pkg/agentpool, pkg/resources/agent_pool.go, pkg/weave/sprint_pool.go). Existing parts to reuse, do not duplicate: agentctl.ApplyLaunchTrustPreseed (a tool's trust_preseed), the gate detection in pkg/agentpty (gate.go, dialog.go), the --yolo meaning in pkg/agentlaunch and bashy chat.

Deliver:
1. settings.json gains yolo (bool, default false); bashy sprint handoff (band lease) and bashy fleet pool reconcile gain --yolo; the flag overrides the setting for that call.
2. yolo on: the session's folder trust gate is cleared for every tool (preseed where declared, otherwise answer the visible gate), and the brief reaches the tool.
3. yolo off: a session at a trust gate is not ready; Start fails, stops the session, and the error names the fix as a command.
4. Tests that fail without the change, using a fake tool that prints a trust gate. bashy fleet pool --help documents the flag and the setting.

Out of scope: gaps 2 and 3 of todo 6eca723ea504, pin bumps in bashy and the umbrella, any release.
