---
id: f5a8581a72fe
kind: story
title: 'S913.2 The chain of command as a shapeware contract: the assistant seat, one root per outpost, every chain ends at a steward'
seq: 4691
status: ready
priority: p0
labels:
    - shapeware
reporter: claude-fable5.2
created: 2026-12-16T17:41:26.210146Z
sprint: 913
sprint_id: 97f94cb6-ff56-5890-a973-839e819d2aa4
sprint_title: The agent identity contract says who every caller is, with an assertion per case
prepared_by: claude-fable5.2
prepared: 2026-12-16T17:41:26.788236Z
prepared_digest: sha256:8cebb6ee66da8b2b453a5b20977c80f3ba051e87bb3caab4890aa4cf1ad4188e
---

Owner, 2026-12-16, formalizing what worked: 'human owner <- personal assistant (any vendor assistant, Duet, dots, Codex CLI, Claude Code, that is working with the user at any time on any device or surface) <- stewards (on each outpost) <- sprint managers <- work agents. There could be other chains that report to stewards too.' The owner confirmed the eight properties below.

Inspected: 'bashy team' already walks role -> sprint manager -> deputy -> steward -> assistant -> owner (yoke/pkg/team); the assistant seat can be taken by a person's session (Sprints 882, 884); shapeware surfaces exist for agent identity and for approvals by a person (bashy/shapeware/agent-identity, hitl). There is no contract for the chain itself, which is why a change could break it unseen.

Spec first: a new surface bashy/shapeware/chain-of-command with CONTRACT.md, judge and lifecycle file in the form of the existing surfaces. The rule in plain words, then one assertion per property:
1. The assistant is a SEAT of the owner, not a session. Whichever of the owner's sessions is active holds it (the identity rule: started by the person is the person). The seat has a mailbox and a memory that belong to the owner; a steward's report sent when no session is open is delivered to the next session, on any tool.
2. One seat, many channels at once: direction from any of the owner's open sessions is the owner's; the record notes the channel.
3. The seat directs and decides technical questions; it cannot give a person-only approval.
4. The seat is not in the delivery path: no story's review, acceptance or merge requires the seat; stewards run with no assistant session open.
5. Every outpost has exactly one root, its steward; all stewards of an owner report to the one seat; the hub only carries.
6. Every chain on an outpost ends at its steward: delivery (managers, workers), standing duties, release, rooms (facilitator, members), scoped deputies, requests arriving from other owners. Nothing running on an outpost has zero or two paths up.
7. Chains of different owners never merge; they meet as requests between owners, each decided in its own chain.
8. With nobody present: escalations wait in the owner's Needs-you; stewards continue inside standing rules; the owner may name a stand-in for the seat, any roster member, with a time limit, which lapses back.
Also carried from the standing rules, each as an assertion: whoever assigns work watches it; a level decides technical questions and sends up only a blocker, a budget overrun, a security concern or a reserved go.

Then make the code conform where an assertion fails (expected: the seat's mailbox and memory across sessions; reports delivered when no session was open) and file what is larger than this story. The shipped guidance (the who-decides-what page, the team and steward command pages) points to the contract.

Acceptance: the surface's judge passes on the gate host; each property has an assertion with its exact command and expected output; the failures found on the way are named on the card.
