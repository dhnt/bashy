---
id: 5aeab993021f
kind: feature
title: venues on the card and bashy meet jump picks the app the room shares
seq: 4802
status: todo
priority: p2
created: 2026-12-18T18:10:38.574904Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - 4cb29b349729
points: 5
---

Split from story 4cb29b349729 at triage, 2026-12-18: that story keeps the one-request Google Meet case, which is the sprint's acceptance and needs no venue list; this part carries the open questions (the card field, the platform venue) and must not hold the acceptance case. No new scope: the acceptance is the parent's. A person's card lists the apps they have (venues), detected and not typed: each outpost reports them from its operating system and from the rods signed in on it, shown per audience. bashy meet jump [--venue V] picks the app the people in the room share, asks its rod for a link, posts the reference in the room and each person's own outpost opens it through the launch role; for im it posts the channel link. A platform venue is offered only when every outpost in the room reports it; an account venue works on any operating system and wins when both exist unless the person's order of preference says otherwise. Prove the platform rule with a fake platform venue; a real FaceTime rod is not in this story until the owner decides. Check first whether a new card field crosses the hub's public card contract: if it does, the hosted side is a release-train item and this story ships the local side. Touches the front door: include the agent-identity judge. Verify: two fake people who both list a venue get one link in their inbox. Plan: docs/plan-apps-bridge-and-bashy-uri.md.
