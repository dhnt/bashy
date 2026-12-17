---
id: 4cb29b349729
kind: feature
title: venues on the card and bashy meet jump into the app the room shares
seq: 4773
status: todo
priority: p2
created: 2026-12-17T20:58:27.057144Z
sprint: 924
sprint_id: ac8305e6-1859-5543-bec7-4901fc765f9d
sprint_title: 'One bridge standard for outside apps: meeting, im, calendar and note as service roles'
---

A person's card lists the apps they have (venues), filled by their agent from the rods registered on their outpost and shown per audience. bashy meet jump [--venue V] picks the app the people in the room share, asks its rod for a link and posts it in the room; for im it posts the channel link. Touches the front door: include the agent-identity judge. Verify: two fake people who both list a venue get one link in their inbox. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-17 (owner question): venues are detected, not typed. Each outpost reports them from its operating system (macOS gives FaceTime) and from the rods signed in on it (a Google account gives Google Meet). A platform venue is offered only when every outpost in the room reports it; an account venue works on any operating system. After the link is posted, each person's own outpost opens it. FaceTime is the reference platform rod; verify at the source how its link scheme starts a call and what the system asks the caller.
