---
id: a98c118c88b1
kind: feature
title: 'Lease a manager from the Steward UI: no session started by hand'
seq: 4453
status: todo
priority: p1
created: 2026-12-14T23:16:23.178899Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
---

Order: second; independent of the first. Repos: yoke (pool, pkg/meet/web), bashy.
Owner 2026-12-14: he started each Codex session by hand, and the supervisor twice had to guess which session he meant.
Check first what exists: the agent pool and leases (Sprint 870), sprint handoff --to band:LN --reviewer SEAT, the steward supervise duty (Sprint 873), and the open owner setup (pool bindings in the pool settings file; an empty file leaves the pool idle).
Change: the supervisor leases the manager from the pool when it hands off a sprint, so a chat request to run a sprint needs no session to exist. The Steward window shows the pool: bindings, free and leased seats, caps. With no binding configured, the window says so and shows the command that adds one; it also offers a Lease control beside a sprint row, which runs the same handoff the chat would. A leased session appears in the sessions list with role manager. Releasing the lease when the sprint is handed back is the existing behaviour; verify it.
Acceptance: tests with a fake pool: a handoff with no live session leases one and the card names it; an empty pool gives the fix command; caps are respected. Sandbox e2e: a chat request to run a backlog sprint ends with a leased manager working it.
