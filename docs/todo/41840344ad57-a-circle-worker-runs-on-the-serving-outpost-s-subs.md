---
id: 41840344ad57
kind: bug
title: A circle worker runs on the serving outpost's subscription sign-in, not an API key
seq: 4596
status: todo
priority: p0
labels:
    - remote-worker
reporter: claude-fable5.2
created: 2026-12-16T02:12:45.252997Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
---

Owner, 2026-12-16: 'fix it as p0 -- must be able to login using subscription'.

State: a worker leased across outposts (Sprint 872; widened to five tools by 78e1a04ed2be, submitted) needs a dedicated model API key per vendor and a git token in the serving host's broker process (BASHY_CIRCLE_*_KEY, BASHY_CIRCLE_GIT_TOKEN). The subscription sign-ins on the serving outpost are not used. This contradicts the standing worker rule in every tool contract: a worker signs in with the vendor's subscription login, never an API key. It also means the owner pays metered rates for work their subscriptions already cover, and a host with sign-ins but no keys cannot serve.

Wanted: the serving outpost runs a leased worker on the sign-in it already has for that tool (the same subscription worker contract its own pool workers use: status check, lane arguments, worker config directory) and on its GitHub sign-in for the review branch. No API key is required. A key stays possible as an explicit option where a tool has no subscription (the key-based plan of one vendor is such a case).

Design question the worker must answer first, in writing on this story, before code: with a subscription sign-in the vendor tool itself reads the credential, so the broker that kept the key away from the worker no longer does. State who can reach the credential and why that is acceptable, for two cases:
- same owner on both outposts: the trust is the same as for that outpost's own pool workers today;
- another member's task (a different owner): the task must not be able to read or use the serving owner's sign-in beyond the leased run. If that cannot be shown, this case keeps the brokered key or is refused with the fix named, and the gap is filed.
The quota and stop rules of the serving owner's subscription apply to leased work.

Rules: no weaker file and network confinement; hosts by role; nothing copied between outposts or through the hub.

Acceptance: sandbox test with stand-in tools: a leased worker starts with a stand-in subscription sign-in and no key; without a sign-in it is refused naming the remote sign-in fix (e4cd5e3f2b07); the cross-owner case behaves as the written design says. Then on the owner's outposts: a real worker leased from the dev box runs on another outpost using the codex sign-in made there on 2026-12-15, with no API key configured.
