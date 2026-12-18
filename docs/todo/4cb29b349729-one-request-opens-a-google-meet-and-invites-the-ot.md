---
id: 4cb29b349729
kind: feature
title: 'One request opens a Google Meet and invites the other person: the skill-script and the two-assistant case'
seq: 4773
status: todo
priority: p1
created: 2026-12-17T20:58:27.057144Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
depends:
    - 0a43a3c5ff82
    - bc41aabac29a
    - 03a8fbac8032
points: 5
---

A person's card lists the apps they have (venues), filled by their agent from the rods registered on their outpost and shown per audience. bashy meet jump [--venue V] picks the app the people in the room share, asks its rod for a link and posts it in the room; for im it posts the channel link. Touches the front door: include the agent-identity judge. Verify: two fake people who both list a venue get one link in their inbox. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-17 (owner question): venues are detected, not typed. Each outpost reports them from its operating system (macOS gives FaceTime) and from the rods signed in on it (a Google account gives Google Meet). A platform venue is offered only when every outpost in the room reports it; an account venue works on any operating system. After the link is posted, each person's own outpost opens it. FaceTime is the reference platform rod; verify at the source how its link scheme starts a call and what the system asks the caller.

Added 2026-12-17 (owner): the users of this verb are agents in vendor assistants. The acceptance case is one plain request, 'open my Google Meet and invite the other', given to one assistant while the other person uses a different vendor's assistant: one Bash# skill-script creates the meeting, opens it on the asker's outpost and sends the link to the other person through bashy chat, where their assistant shows it. One call, found from the plain words, JSON out, errors that name the fix. Test it with two fake people on two different assistants.

Changed 2026-12-18 (triage): this story now holds only the acceptance case and is p1: one Bash# skill-script, found from the plain words 'open my Google Meet and invite the other', creates the meeting through the Google Meet rod, opens it on the asker's outpost through the launch role and sends the bashy:// reference to the other person through bashy chat, where their assistant shows it and opens it on request. Test with two fake people on two different assistants. It needs no venue list: the request names the app. The venues on the card, the detection, bashy meet jump and the platform venue moved to story 5aeab993021f.
