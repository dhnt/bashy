---
id: 800d7a693c01
kind: feature
title: 'B3: small Team page at /team/: who is on the team, what each does now, add or stop one'
seq: 5238
status: done
priority: p1
labels:
    - team
reporter: owner
created: 2026-12-24T20:02:36.732732Z
assignee: agy-gemini4-carbon
sprint: 976
sprint_id: 52fba77e-671b-519b-879f-be30041172fd
sprint_title: 'Team B: assistant chat in Today, and the Team page'
closed: 2026-12-25T06:43:23.713728Z
closed_by: claude-opus5.6
submitted_by: agy-gemini4-carbon
submitted: 2026-12-25T05:28:44.864024Z
---

For rc.61 (owner, 2026-12-24: "yes come back and release it"), for people who never use a terminal: plain words and buttons, no ids or commands in the main view.

In: the list from `bashy team show --json` with name, what each member does now and for which work; a button to add a member (from the tools already signed in) and one to stop or remove one, each asked for confirmation; a link from Today. Writes run the same code as the agent and team commands. Same owner sign-in and origin checks as the chat. Not in the default device scope. Contract assertions first.

Later, not here: the tree, editing a member, watching or steering its terminal.
