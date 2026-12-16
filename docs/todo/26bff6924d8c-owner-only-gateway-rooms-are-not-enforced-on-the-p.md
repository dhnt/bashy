---
id: 26bff6924d8c
kind: bug
title: 'Owner-only gateway rooms are not enforced on the pull route: a member''s pulled room_list returns the owner''s rooms'
seq: 4651
status: ready
priority: p0
labels:
    - gateway
    - security
created: 2026-12-16T06:02:23.554781Z
sprint: 899
sprint_id: 2886d398-0375-5215-ad62-4d273bc34dde
sprint_title: 'Dogfood train, stage 1: hub deploy and a LAN candidate on the owner''s outposts'
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:31:55.489119Z
prepared_digest: sha256:e8475fff3edaf8c8313f6864b04f63960bd72938ae02d12a48216a61eee6c514
---

Found by Sprint 899 gateway-mvp 2026-12-16T05:53:15Z-06:01:25Z (bashy 6e9da40b, yoke 7902bfe5, outpost 2ae60520, hub 6d0afb32 + harness d5e997e7 owner-only). 211 PASS / 2 FAIL. Owner duet room_list over sync: ok. Member campus (dots) over sync: refused with the repair text (PASS). Member hub (muse) over PULL: NOT refused. Master MCP log 06:01:15 'tool=room_list client=muse outcome=ok'. Master task f3526a22-528b-539b-b906-b13fe36b8fc4 (owner hub@example.test, host win2) events: directive (author hub@) -> ack, queued, running, result, done (all author operator@example.test, i.e. the owner's outpost win2 executed it). The result text is the owner's room list (room 2026-12-16-gateway-demo-room-4a37, members operator, campus, hub). Cause (to confirm in code): the account-seat check (bashy internal/agentos/mcp_gateway.go:89 -> gatewayAccountSeat) runs only on the sync gateway MCP path; the pull directive path on the outpost (Sprint 863 request wait / directive runner) executes room tools for an admitted Meet member without it. The owner decision (MB19722/23, owner-only gateway rooms) is therefore enforced on one route only. Evidence: gate host /root/s899-e2e/gateway-mvp-or-20261216T0553Z.tgz (sha256 564be628..), gateway-mvp-or.log, gateway-mvp-or.evidence.json. Fix direction: apply the same owner seat check to room (and chat) tools in the pull directive path, with negative tests for a member over pull.
