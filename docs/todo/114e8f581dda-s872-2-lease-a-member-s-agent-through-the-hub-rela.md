---
id: 114e8f581dda
kind: feature
title: 'S872.2: lease a member''s agent through the hub relay'
seq: 4435
status: done
priority: p1
created: 2026-12-14T18:34:06.036277Z
assignee: codex-d4dab134
sprint: 872
sprint_id: 2276da9f-35bf-54d8-9bc3-b6c222482560
sprint_title: Agent leases across outposts and owners in a circle
closed: 2026-12-14T19:29:36.710647Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md, 'Sprint 872'. handoff --to band:L4 --circle NAME may pick a member's advertised instance. The lease request travels as a directive through the hub relay and is applied on the hosting outpost through the same checks as weave conduct (authenticity stamp, membership admission, the hosting owner's approval rule); the hub is an untrusted relay. The hosting owner's quota is spent under their terms. A non-member, a forged request or a denied approval is refused with the cause. Tests on the Sprint 859 two-owner harness.
