---
id: 2dea9d4b81c5
kind: enhancement
title: 'Shared cloud team budget: agents need a reservation for budget headroom, not mb coordination'
seq: 5038
status: todo
priority: p3
labels:
    - supervision
created: 2026-12-22T10:59:42.009549Z
---

Remote supervision retrospective (Sprint 956 story 1): a licensed run stopped at the provider team's monthly ceiling and waited about 21 minutes for another agent to destroy its QA droplet; the two agents coordinated by board messages. Wanted: a claim-like reservation of budget headroom in the team, visible to both, released when the host is destroyed.
