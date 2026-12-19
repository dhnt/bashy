---
id: dbbaa1902c41
kind: bug
title: 'shape: preferredShapingAgent picks uncontained --dangerously-skip-permissions binding before sandboxed tools'
seq: 4873
status: todo
priority: p2
reporter: instance/eb66c4b2-e917-4023-8594-2347b3d4f7ee
created: 2026-12-19T02:25:22.818305Z
parent: c70337ad737b
depth: 1
---

Root cause: preferredShapingAgent (bashy/internal/agentos/shape_local.go) ranks operable bindings by band and name without checking whether agentlaunch refuses an uncontained --dangerously-skip-permissions tool (agy), causing shape wish without --agent to fail with 'agent launch: refusing to launch agy with --dangerously-skip-permissions' even when sandboxed codex (--sandbox workspace-write) is operable on the same host.
