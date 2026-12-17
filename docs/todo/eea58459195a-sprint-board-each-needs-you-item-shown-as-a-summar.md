---
id: eea58459195a
kind: feature
title: 'Sprint board: each Needs-you item shown as a summary, with a Discuss button that opens a conversation with the person'
seq: 4766
status: todo
priority: p1
labels:
    - board
    - hitl
reporter: owner
created: 2026-12-17T19:11:57.691743Z
sprint: 917
sprint_id: b994555f-6a8b-559d-8332-14e318452864
sprint_title: 'Auto evolve, started with the person: a steward per outpost, intake that works, triage as a human session'
---

Owner, 2026-12-17, in session, after making human approval the default for auto evolve: 'there should be needs you item (summarized) and a button to discuss with human users on the sprint board.'

What exists (inspect before building): the hitl surface is contracted (bashy/shapeware/hitl/CONTRACT.md): every undecided request in state open, overdue or escalated is listed on the sprint board as Needs you with its options and recommendation, and the signed-in owner answers there (yoke pkg/webconsole/panel_needs.go: needView, handleNeedAnswer; tests TestBoardOverviewCarriesNeedsYou, TestBoardAnswerSignedInOwner). The card shows the full request and answer buttons only. Story 0f9bac257239 (Sprint 922) covers option names and the default on that card. Rooms for a conversation exist (bashy meet, bashy chat).

Gap: (1) no short summary per item: the card shows the request as the agent wrote it; (2) no way to talk before deciding: the only actions are the option buttons, so a person who has a question must leave the board.

Reading of the owner's words, to confirm before build (the writer's interpretation, not the owner's): 'summarized' = one plain line per item saying what is asked and what happens by default, detail on request; 'discuss' = a button on the item that opens a room with the requesting agent, carrying the request, and the request stays undecided until the person answers. 'Human users' may also mean other people (a team member) can be brought into that discussion: ask.

Rules that apply: spec first (change CONTRACT.md with one assertion per case, the existing answer path kept); one UI part drawing a record a CLI verb returns, so the same summary and discuss action reach the terminal and the assistant view; the person's answer still goes through the signed approval chain; no Chrome tests on the dev box.

Acceptance: an unattended test with a stand-in person: a pending request appears on the board as one summary line; Discuss opens a room that holds the request; a message in the room does not decide it; answering afterwards decides it once; the hitl judge passes.
