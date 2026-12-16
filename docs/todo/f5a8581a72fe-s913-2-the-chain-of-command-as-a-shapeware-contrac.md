---
id: f5a8581a72fe
kind: story
title: 'S913.2 The chain of command as a shapeware contract: the assistant seat, one root per outpost, every chain ends at a steward'
seq: 4691
status: done
priority: p0
labels:
    - shapeware
reporter: claude-fable5.2
created: 2026-12-16T17:41:26.210146Z
assignee: pool-l7ibuf4k4upz4ao6
sprint: 913
sprint_id: 97f94cb6-ff56-5890-a973-839e819d2aa4
sprint_title: The agent identity contract says who every caller is, with an assertion per case
closed: 2026-12-16T19:16:04.975525Z
closed_by: pool-l7ibuf4k4upz4ao6
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:14:20.759206Z
prepared_digest: sha256:880b9f066a1481e4541139f3330f07198653f70862759f8e0a39c443620e8cea
submitted_by: pool-l7ibuf4k4upz4ao6
submitted: 2026-12-16T19:09:54.972103Z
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

## The rod: chains are added with the team verbs (owner, 2026-12-16)

"Rod, not fish: ensure bashy also has command CRUD for adding chains to report to the steward."

Inspected: it has. 'bashy team add ROLE --reports-to PARENT --scope S --budget N', 'team set', 'team assign', 'team vacate', 'team rm' (children move up), 'team show', 'team chain', and templates: 'team templates' (shipped: release, webapp), 'team apply NAME --scope S', 'team save NAME --scope S'. Every write checks the graft rule: the parent exists, no cycle, the role reaches the steward, depth at most 6. A role is a board address with its own inbox that survives a handover. The person and the steward may add anywhere; an agent only at or below a role it holds.

So nothing new is built for this. The contract asserts it, one assertion per verb: a chain added under the steward reaches it; one that would not reach the steward, a cycle and too deep a chain are refused with the fix; rm moves children up; a template applies and saves a whole chain; mail to a role reaches its holder across a handover.

DEFECT found while checking, to fix in this story or S913.1: from the owner's own attended session in a vendor tool (which is the person under the identity rule), 'bashy team add rod-check --reports-to steward' is refused: 'team: authenticate "claude": authored communication: the launch belongs to a different speaker', and the fix it names, 'bashy agent whoami', answers 'running under tool "claude", which is not an agent identity'. The person cannot use the rod from their own session, and the named fix goes in a circle. Assertion to add: the person's session adds, changes and removes a role; the refusal of a caller that may not names a fix that works.

Also worth a shipped template each, since they are the chains every outpost has: delivery (manager and workers), standing duties, rooms (facilitator and members). Add them only as templates in the existing form.

Also assert (owner, 2026-12-16, the general form): an outpost's organization is managed by two sets of verbs and no other: the agent verbs for members (tool and model) and the team verbs for chains (who reports to whom), joined by team assign. The roster shows for each member the role it holds in a chain.

## FIRST ITERATION (MVP), owner 2026-12-16: this section overrides the scope above

Write the contract and its judge for what must hold NOW; change code only for a failing assertion that is small:
1. The chain: every role reaches the steward; steward, assistant and owner are fixed; one steward per outpost.
2. The team verbs: add, set, assign, vacate, rm, show, chain, and one template applied and saved; the graft refusals (no parent, cycle, does not reach the steward, too deep) with their fixes.
3. The seat: a person's session takes the assistant seat; the seat cannot give a person-only approval; no story's acceptance requires the seat.
4. The stall and reap rows of story 74c3aa3d3254's first iteration.
Deferred to a second iteration, listed in the contract as 'not yet asserted': the seat's mailbox and memory across sessions and vendors, reports delivered when no session was open, many channels at once, the stand-in with a time limit, chains of other owners, the three extra templates.
