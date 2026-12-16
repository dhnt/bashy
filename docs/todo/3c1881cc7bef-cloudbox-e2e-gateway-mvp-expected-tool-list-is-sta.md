---
id: 3c1881cc7bef
kind: bug
title: cloudbox e2e gateway-mvp expected tool list is stale since 2026-12-03; 14 gateway tools added 2026-12-08 are not in it
seq: 4625
status: ready
priority: p1
labels:
    - e2e
    - cloudbox
created: 2026-12-16T04:18:24.147421Z
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:31:57.142491Z
prepared_digest: sha256:de008756d80856383e83ccd7be2062b65971c44eefa09977db49ed6c87fc2510
---

Found by Sprint 899 (gateway-mvp rerun 2026-12-16T04:07Z on the gate host, harness a809acc2 = 6d0afb32 + 0329dc30 fix). Check 'gateway host and desktop tools' (cloudbox script/e2e_fleet/gateway_mvp.py:316) requires tools/list == a hard-coded expected set last edited 2026-12-03 (dec284f7). Registered since then, in frozen 6d0afb32 AND live v0.18.106: gateway_member.go (fcd09338, 12-08): circles, member_accept, member_invitations, member_of; gateway_feed.go (fcd09338): feed_follow, feed_following, feed_read, feed_unfollow; gateway_room_card.go (ac6fe53a, 12-08): room_card_ack, room_card_list, room_card_post, room_card_read, room_card_wait; gateway_today.go (ad783b21, 12-08): today. 14 names, matching the live connector's list. The candidate does not change tool registration vs v0.18.106. The check was masked since 12-09 by 0329dc30 (runs never reached it). The second FAIL 'harness (gateway host and desktop tools)' is the wrapper (e2e_multisat.py:3168) recording the same AssertionError. Diagnostic branch s899-tools-diag (on a809acc2) records the exact missing/unexpected names; to be confirmed by a measured run. Fix: update the expected set to the registered tools (test defect), keeping the equality assertion. Related: 0329dc30, d9201114.
