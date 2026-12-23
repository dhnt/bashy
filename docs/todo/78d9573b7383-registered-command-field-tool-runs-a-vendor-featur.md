---
id: 78d9573b7383
kind: feature
title: 'Registered command field tool: runs a vendor feature through the managed launcher'
seq: 5130
status: todo
priority: p1
labels:
    - vendor-services
reporter: claude-opus5.6
created: 2026-12-23T23:08:59.072623Z
sprint: 969
sprint_id: 3f21b6e6-c0f1-5a84-9508-7a3e438e67c0
sprint_title: 'Vendor features as registered commands: agents add them as data'
points: 5
---

Spec: docs/sprint-969-master-execution-plan.md (G1). Repos: yoke, bashy.

Add one optional field, tool:, to fleet.Command (yoke pkg/core/fleet/types.go), valid only with exec. It says the argv belongs to that vendor tool. When set, dispatch (runRegisteredFrontDoor in bashy internal/agentos/registered.go and the in-shell path) projects the record to a fleet.ToolCommand in print mode and calls the existing toolcmd.Run. No second runner.

commands add refuses, naming the fix: an unknown tool; an argv whose program is not that tool's binary; a permission-bypass flag; missing effects. The caller's text stays one operand, so it can never become a vendor flag (Sprint 626 F1).

Done when tests with a fake vendor binary show: a record with tool: uses the managed launch and its environment; each refusal; text such as --version arrives as text; a record that declares spend or send is refused without --yes; a record without tool: behaves exactly as before. The agent-identity judge passes.
