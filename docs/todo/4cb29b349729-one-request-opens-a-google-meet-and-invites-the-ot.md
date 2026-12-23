---
id: 4cb29b349729
kind: feature
title: One request opens a Google Meet and invites the other person
seq: 4773
status: done
priority: p1
created: 2026-12-17T20:58:27.057144Z
assignee: codex-gpt6.3-astra
sprint: 963
sprint_id: 9b179893-e687-5075-be6e-aa6927bd7eab
sprint_title: 'Name it, call it, find it: bashy:// references, one-request Google Meet, agents findable by name'
depends:
    - 0a43a3c5ff82
points: 3
closed: 2026-12-23T19:41:34.273727Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T19:41:33.373638Z
---

One Bash# skill-script, found from the plain words "open my Google Meet and invite NAME". In one call it checks the recipient (bashy chat recipient), creates the call with google meet-create, opens it on the asker's desktop and sends the link with bashy chat send. JSON out; errors name the fix.
- Only https://meet.google.com/ links are accepted; the link is passed as an argument, never through a shell.
- With no desktop it returns the link as data.
- An unknown recipient is refused before a call is created.
- If sending fails after the call exists, it reports the link and the retry and creates no second call.
Verify: two fake owners on two assistants in bashy/tests/circle-chat-e2e (native target), with the fake Google API and a fake opener: one call created, the second owner reads the same link. Include the agent-identity judge (once for the sprint, on the final pins).
Not in this story: the general launch role, venues, wrapping the invitation in a bashy:// reference.

Plan: docs/sprint-963-master-execution-plan.md.

## Original scope (kept as a record; replaced by the text above on 2026-12-23)

A person's card lists the apps they have (venues), filled by their agent from the rods registered on their outpost and shown per audience. bashy meet jump [--venue V] picks the app the people in the room share, asks its rod for a link and posts it in the room; for im it posts the channel link. Touches the front door: include the agent-identity judge. Verify: two fake people who both list a venue get one link in their inbox. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-17 (owner question): venues are detected, not typed. Each outpost reports them from its operating system (macOS gives FaceTime) and from the rods signed in on it (a Google account gives Google Meet). A platform venue is offered only when every outpost in the room reports it; an account venue works on any operating system. After the link is posted, each person's own outpost opens it. FaceTime is the reference platform rod; verify at the source how its link scheme starts a call and what the system asks the caller.

Added 2026-12-17 (owner): the users of this verb are agents in vendor assistants. The acceptance case is one plain request, 'open my Google Meet and invite the other', given to one assistant while the other person uses a different vendor's assistant: one Bash# skill-script creates the meeting, opens it on the asker's outpost and sends the link to the other person through bashy chat, where their assistant shows it. One call, found from the plain words, JSON out, errors that name the fix. Test it with two fake people on two different assistants.

Changed 2026-12-18 (triage): this story now holds only the acceptance case and is p1: one Bash# skill-script, found from the plain words 'open my Google Meet and invite the other', creates the meeting through the Google Meet rod, opens it on the asker's outpost through the launch role and sends the bashy:// reference to the other person through bashy chat, where their assistant shows it and opens it on request. Test with two fake people on two different assistants. It needs no venue list: the request names the app. The venues on the card, the detection, bashy meet jump and the platform venue moved to story 5aeab993021f.
