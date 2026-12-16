---
id: 4f5400fc29cc
kind: bug
title: S913.4 The roster shows the role a member holds in a chain, not only its record role
seq: 4693
status: ready
priority: p1
labels:
    - roster
reporter: claude-fable5.2
created: 2026-12-16T17:48:21.315704Z
sprint: 913
sprint_id: 97f94cb6-ff56-5890-a973-839e819d2aa4
sprint_title: The agent identity contract says who every caller is, with an assertion per case
prepared_by: claude-fable5.2
prepared: 2026-12-16T17:50:28.877536Z
prepared_digest: sha256:09195a6908cb709a9d30ee89ad1a094e4e0d3b64c66440d46e22bc7152b5c6e1
---

Seen 2026-12-16: 'bashy agent roster' lists every member as 'member' (for example 'Calla · member · Codex · gpt6.3-astra · the dev box · active') although that member holds the steward seat. A roster is read to see who does what. Fix: for each member show the roles it holds in the chain ('steward', 'manager of sprint N', 'reviewer for sprint N', or none), from the team records; the member's record role stays as a default label. Same in the room participant list and on sprint cards. Test: a stand-in member assigned to a role shows that role; vacated, it shows none.
