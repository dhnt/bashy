---
id: ea4b5a1d910e
kind: story
title: 'S912.2 The roster verb and the display rule: nick first with role and vendor, the person with their channel, no session names'
seq: 4680
status: done
priority: p1
labels:
    - roster
reporter: claude-fable5.2
created: 2026-12-16T12:05:27.130846Z
assignee: pool-qwjlzig5eybyso7t
sprint: 912
sprint_id: 5b9ca285-6e4d-540c-9700-93a816dc0f11
sprint_title: A fixed roster of named team members, and rooms that answer
closed: 2026-12-16T13:19:49.882524Z
closed_by: pool-qwjlzig5eybyso7t
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:29:32.500059Z
prepared_digest: sha256:beb08db75445dcad89ea94eb810a6775a9a1be59bf9edb32e877d7d98e0b810b
submitted_by: pool-qwjlzig5eybyso7t
submitted: 2026-12-16T13:17:20.93935Z
---

See docs/plan-team-roster-and-rooms.md, story S2, with its inventory and design.

## The person: one entry, editable name (owner, 2026-12-16)

"Regardless where the owner joins, there is only one, and the name or nickname could also be changed via CLI/MCP (but not the email); everything should be able to be added, removed or updated, e.g. any other fields."

Inspected: a person's public card is set with 'bashy profile set' and shown with 'bashy profile show' (both also over MCP); posts through an assistant are stored as 'product@profile id'.

Add to this story: every surface resolves a person by their profile id to ONE entry and shows the profile's name or nickname, with the channel as a note; a change of name or nickname through the profile verbs shows everywhere at the next read, with history kept under the id; the email is not editable through these verbs and the refusal says why; any other field of a person or a member can be added, removed or updated by the existing set verbs, and the roster shows them. Test: one stand-in person posts from the page and through two stand-in assistants and appears once; a rename shows on old and new posts.

## The identity rule, simplified by the owner (2026-12-16)

"If I started it, it should always be the owner, regardless; this solves the problem for Duet, desktop, browser and any future surface or device a vendor supports. Only agents started by the dispatcher get different names, based on the roster and resource limits."

Two cases, no third:
1. Started by the person: the identity is the person, with the tool or assistant as a channel note. This covers a vendor CLI the person opened at a terminal, a desktop app, a browser, a phone, and whatever surface comes next. A seat the person's session holds (the assistant seat) is a role of the person's session, not another name.
2. Started by the dispatcher (pool, sprint, room, weave): a roster member's name.
Unchanged: speaking as the person is not deciding as the person; a person-only approval still needs the person's own confirmation on their device.

How bashy tells which case (the vendor CLI does not know and is not asked). Inspected, yoke/pkg/bus/adhoc.go and actor_ancestry.go: a caller that carries a launcher variable (BASHY_PRINCIPAL, the instance variables, BASHY_AGENT, WEAVE_AGENT) is taken as already named; otherwise bashy looks up the process tree for a vendor harness above the command and gives the session an ad hoc agent identity keyed to that harness's session.
Change:
- Decide by the process tree, which a process cannot edit: if a dispatcher launch is an ancestor, the caller is the member the dispatcher recorded for that launch (the dispatcher records the harness process at launch); if the nearest harness has no dispatcher above it and is attended (a terminal of the logged-in person), the caller is the person, channel = that tool; a caller with neither (detached, re-parented) is unattributed and is refused for anything that needs an identity, with the fix.
- Environment variables become hints for display only. A dispatched worker that unsets them does not become the person, and a person's session that sets one does not become a member.
- Remote assistants are the person by their signed-in account on the hub (the OAuth client names the channel); no process is involved.
- The ad hoc agent name for a person's own session goes away: it is the person via the tool.
Tests with stand-ins: a harness started under a stand-in dispatcher is its member even with every launcher variable removed; a harness started from a terminal is the person even with BASHY_AGENT set to a member's name; a detached caller is refused with the fix; one person through a terminal tool and two assistants is one participant.
