---
id: 89fc0080df41
kind: bug
title: 'Gateway member seats: no authoritative member-to-profile binding; HMAC does not cover the client header or task id'
seq: 4647
status: todo
priority: p1
labels:
    - gateway
    - security
created: 2026-12-16T05:31:44.017883Z
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'A request reaches a member''s agent: addressed task, claim and answer through a vendor assistant'
---

Found by Sprint 899 read-only mapping (bashy 6e9da40b, yoke 7902bfe5, cloudbox 6d0afb32) while fixing gateway-mvp 'tool room_list accepted' for admitted circle member campus (client dots). Facts with paths: (1) gatewayRoomIdentity (bashy internal/agentos/mcp_gateway_room.go:45-53) takes the member from Remote-User and the client from base64 X-Gateway-OAuth-Client, and verifies no signature; the HMAC is checked only via siteMCP.caller in gatewayAccountSeat (mcp_site.go:101-153 -> yoke pkg/coopauth/coopauth.go:234-311). It covers user, groups, prefix and timestamp (+-60 s, no nonce) but NOT X-Gateway-OAuth-Client, the task id or the idempotency key. (2) The hub binds the client name to the OAuth client id (satellite_login_master.go:308-311; host_proxy.go:218-222 re-stamps the header), but the outpost HMAC does not carry it. (3) No signed exchange, header or grant copy carries the member's profile id (satellite_token_wire.go:10-17; api/satellite_login.go:44-54; host_grants_copy.go:18-21 CopyMember {Email,Circle}). The only lookup, GET /api/v1/profiles?email= (routes_profiles.go:26; contact_profiles.go:121-132, host credential allowed), is visibility-gated (private 404; members-only needs mutual circle, contact_profiles.go:385-405), so it is not authoritative. (4) The task id is an unkeyed hash of email and key (hub api/gateway.go:163; yoke pkg/weave/gateway_room.go:35-38). (5) S795 b9c5c79a (bashy 3ef3a00e, f8455e57; yoke 4940492c) made product@profile-id seats owner-only; bashy tests assert member refusal (mcp_gateway_chat_test.go:128-134, :139-143), while cloudbox script/e2e_fleet/gateway_rooms.py:53-58 (12-02) expects members dots and muse to list and post. Options: (A) hub carries a signed member profile id (in the outpost HMAC'd identity or CopyMember), outpost binds seat = product@that id, HMAC extended to the client header and task id; needs a hub change and redeploy. (B) owner decides members do not use the owner's outpost rooms through the gateway, and the scenario changes. Owner decision needed between A and B.
