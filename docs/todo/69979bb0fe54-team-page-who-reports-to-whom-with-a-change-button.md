---
id: 69979bb0fe54
kind: feature
title: 'Team page: who reports to whom, with a Change button'
seq: 1798146181
status: done
priority: p1
labels:
    - today
created: 2026-12-27T18:59:03.138528Z
assignee: claude-opus5.6
sprint: 999
sprint_id: 511dd2e7-adb5-572a-8fb3-2d5b9600fcf4
sprint_title: Today chat fixes and the Team page
closed: 2026-12-29T09:54:06.419293Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-29T09:54:05.097256Z
---

Owner, 2026-12-27 (approved). The page no longer has a way to choose the personal assistant.
Shows: owner, personal assistant, steward, sprint managers, workers; for each the holder and whether it runs. The owner row shows the person, not "vacant".
Change: a button beside the assistant, the steward and each sprint manager opens the list of team members. One who cannot be picked stays visible with the reason in plain words.
Chat: the assistant's name in the chat pane links here; the hidden "Make X my assistant" action is removed.
Only on this computer at first; a phone reads.
Exists: `bashy team chain --json`, `bashy team show`, `bashy team assign`; POST /api/today/chat/assistant. Every change is the same command an agent can run.
Contract first: shapeware/today-chat and chain-of-command.
Accept: the three roles can be changed from the page and the command with the same result; a refused member shows why; a phone gets no Change button and a direct call is refused; a change is recorded with who made it.

2026-12-28: to the backlog when Sprint 993 closed, p1 to p2. The plan stays docs/plan-today-and-long-running-agents.md.
