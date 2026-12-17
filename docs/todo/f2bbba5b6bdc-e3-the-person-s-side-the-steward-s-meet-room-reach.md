---
id: f2bbba5b6bdc
kind: feature
title: 'E3 The person''s side: the steward''s meet room reached from Duet and Dots, and the approval shown to the person'
seq: 4717
status: done
priority: p1
labels:
    - examples
created: 2026-12-17T00:04:41.216397Z
assignee: claude-fable5.2
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
closed: 2026-12-17T11:53:16.401222Z
closed_by: claude-fable5.2
prepared_by: qiangli
prepared: 2026-12-17T00:05:42.069115Z
prepared_digest: sha256:02478488f96dbe0b970ad6053dc2f6223d16d1220d819cce812d8626fc22ca92
submitted_by: claude-fable5.2
submitted: 2026-12-17T11:53:05.485861Z
---

Plan: docs/sprint-918-master-execution-plan.md. Depends on E2. Behaviour: bashy meet opens a room with the steward as participant; a person reaches it from Duet or Dots with the existing room and chat tools; a restart request reaches the person through the approval chain. No hosted-plane change. Verification: an automated run where a fake vendor-assistant client asks, gets the answer, sees the approval request, an agent in the chain answers it, and the retry succeeds, with no person and no real account. Fallback if a hosted gap blocks it: drive the room with bashy meet on the outpost and say so in the entry.
