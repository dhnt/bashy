---
id: ea4b5a1d910e
kind: story
title: 'S912.2 The roster verb and the display rule: nick first with role and vendor, the person with their channel, no session names'
seq: 4680
status: ready
priority: p1
labels:
    - roster
reporter: claude-fable5.2
created: 2026-12-16T12:05:27.130846Z
sprint: 912
sprint_id: 5b9ca285-6e4d-540c-9700-93a816dc0f11
sprint_title: A fixed roster of named team members, and rooms that answer
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:10:59.265444Z
prepared_digest: sha256:dba60a99b5a54f54ef22fc29c83a278c38234b777d7b600f61f8065687599eb4
---

See docs/plan-team-roster-and-rooms.md, story S2, with its inventory and design.

## The person: one entry, editable name (owner, 2026-12-16)

"Regardless where the owner joins, there is only one, and the name or nickname could also be changed via CLI/MCP (but not the email); everything should be able to be added, removed or updated, e.g. any other fields."

Inspected: a person's public card is set with 'bashy profile set' and shown with 'bashy profile show' (both also over MCP); posts through an assistant are stored as 'product@profile id'.

Add to this story: every surface resolves a person by their profile id to ONE entry and shows the profile's name or nickname, with the channel as a note; a change of name or nickname through the profile verbs shows everywhere at the next read, with history kept under the id; the email is not editable through these verbs and the refusal says why; any other field of a person or a member can be added, removed or updated by the existing set verbs, and the roster shows them. Test: one stand-in person posts from the page and through two stand-in assistants and appears once; a rename shows on old and new posts.
