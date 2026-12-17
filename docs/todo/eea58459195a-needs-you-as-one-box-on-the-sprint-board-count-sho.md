---
id: eea58459195a
kind: feature
title: Needs-you as one box on the sprint board (count, short line, severity) that opens a planning session with the person
seq: 4766
status: done
priority: p1
labels:
    - board
    - hitl
reporter: owner
created: 2026-12-17T19:11:57.691743Z
assignee: claude-opus5.5
sprint: 917
sprint_id: b994555f-6a8b-559d-8332-14e318452864
sprint_title: 'Auto evolve, started with the person: a steward per outpost, intake that works, triage as a human session'
closed: 2026-12-17T21:45:22.902686Z
closed_by: claude-fable5.2-s917
submitted_by: claude-opus5.5
submitted: 2026-12-17T19:57:56.188997Z
---

Owner, 2026-12-17, in session. First: 'there should be needs you item (summarized) and a button to discuss with human users on the sprint board.' Then, asked what was meant: auto evolve is not ready for full autonomy after the early experiment, so a person in the loop is required to stop agents creating sprints without limit; and there should be 'a UI for planning with the developer ... to notify and have a session like the one we are having now to plan the sprints (hitl) instead of a long list of all the items on the sprint board (or the sprint embedded app for duet/dots etc)', shown 'as single box with number of needs, a brief short message and the severity, e.g. runtime error with red bell', with the list 'shown during the planning session with all other backlog items', 'either a chat box on the sprint page (desktop/browser), [or] for duet/dots inline discussion'. Detailed design left to the agent; what follows is that design, to be confirmed by the owner before build.

Owner's summary of the design, same session: 'that is. a) a way to just notify the owner/user b) a way to discuss/plan'. So the whole story is two things: (a) notify = the one box (design 1); (b) discuss and plan = the session it opens (design 2 to 4). Points 5 and 6 are the limits on both. Anything that serves neither is out.

This story is the view for E3 (e5553dd3, triage is a session with the person). E3 is the session; this is how the person is told and how they enter it.

## What exists (inspect before building)

- hitl surface, contracted (bashy/shapeware/hitl/CONTRACT.md): every undecided request (open, overdue, escalated) is listed in full on the board as Needs you, with option buttons for the signed-in owner (yoke pkg/webconsole/panel_needs.go; pkg/ask).
- Intake records: failed commands and other sources land as backlog items with a source (E2, 0617d3fa).
- Sessions on sprint cards: bashy session (plan, serve, join). Rooms: bashy meet, bashy chat.
- The embedded view a vendor assistant draws (today; Sprint 922 P3), and bashy ui parts.
- Story 0f9bac257239 (Sprint 922): option names and the default on the present card.

## Outside practice (from memory, to verify at build)

A bell with a count, coloured by the worst item (most issue trackers and pager tools); a triage inbox that is worked through in one sitting, not a standing list; an embedded view that posts a message into the host conversation (the MCP Apps host-message call). Nothing is taken as code.

## Design

1. **One box, not a list.** The board's Needs-you list is replaced on the overview by one part: a bell, a count, one short line, a severity.
   - Count: everything waiting on the person: undecided requests plus new intake items not yet looked at in a session.
   - Severity is the worst item's: red = a runtime error, a blocked sprint or an overdue request; amber = a decision is waiting; grey = grooming only (duplicates, stale items). Colour is never the only signal: the word is shown too.
   - The line is the worst item in plain words plus 'and N more'. No detail on the overview.
   - Nothing waiting: the box says so and stays small.
2. **One action: Plan with me.** It opens the planning session. No answer buttons on the overview.
3. **The session holds the list.** Its agenda is the waiting requests first, by severity, then the backlog grouped and counted as E3 describes. The agent goes through it with the person, as in a conversation: proposes, the person answers, the agent acts and records.
4. **Where the session happens.**
   - Board on desktop or browser: a chat box on the sprint page, beside the agenda.
   - Duet, Dots and other vendor assistants: the embedded box posts a message into the conversation and the session continues inline there, with the same agenda drawn by the same part.
   - Terminal: the same record and the same session through the CLI verb.
5. **Deciding stays where it is.** A message in the session never decides a request. A decision is an answer through the signed approval chain, made by the signed-in owner, once. The existing answer path keeps working and moves into the session's agenda item.
6. **Nothing starts by itself.** With no session, the box only counts. No agent dispatches, creates a sprint, closes or supersedes from it (E1's setting, off by default).

## One record, one part

A CLI verb returns the record with --json (count, severity, line, per-severity counts, session reference); the part draws it for terminal, web, the assistant view. No second implementation per surface. Text in the record is data: drawn as text, never as markup, and it never carries a requester's argv or working directory (the present rule of the needs view).

## Security

Only the signed-in owner can open the session from the board and answer in it. Text from a runtime error or another agent is untrusted: it is shown, never executed, never treated as an instruction to the planning agent. The chat box gives no route around the approval chain.

## Not in this story

Bringing another person into the session (ask the owner first), notifications outside the board and the assistant (messengers are Sprint 920), any change to how intake records are made (E2).

## Acceptance

Contract first: the hitl contract gains the rule and one assertion per case, the present answer path included. Unattended test with a stand-in person: three waiting items of different severity give one box with count 3, severity red and the red item's line; Plan with me opens a session whose agenda holds the three and the backlog; a chat message decides nothing; an answer decides once and the count drops; with no session nothing is dispatched. The same record drives the terminal, web and embedded views. The hitl judge passes. No Chrome tests on the dev box.
