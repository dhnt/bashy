---
id: 29dc301d8a64
kind: enhancement
title: 'Today chat made simple: the agent, the conversation, the box'
seq: 1798146069
status: done
priority: p1
created: 2026-12-26T01:05:37.136769Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T12:02:45.177582Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T01:16:03.658985Z
---

Owner, 2026-12-25: "redesign the chat window. too complicated, even I cannot figure out how to use it. it should be just the agent I want
to talk to and the output/input like all chat conversations. other details should be links, e.g. rooms/sprints, not on this personal
assistant page. I would just put: Agent / output / input (send), but leave the details to you."

The pane has three things and nothing else:
1. The agent: one line at the top, "Yara · Antigravity · Gemini 4 Carbon · L4" with a dot for its state. A click opens a plain list of
   agents to switch to: the assistant first, then agents that are working, then the rest of the team. One entry per agent, never per
   seat. No sprint numbers or role codes in the list; an agent that runs a sprint has a short "runs: TITLE" under its name.
2. The conversation: that agent's messages, newest at the bottom, scrolled there; sending and failed states in small text at the message.
3. The box: several lines, Enter sends, Shift+Enter is a new line, one Send button.

What goes away from the pane: the To list of seats, the "Start a session" form, Change, the picker, explanatory text.
What happens instead:
- Writing to an agent that is not running starts it. The first time, one line above the box asks only what is needed:
  "Yara is not running. Start in [project]" with "may work without asking me" off by default, and Start. The message typed is kept and is
  the first thing the agent gets. The project is remembered. An agent that cannot start says why in one sentence, with a link to Team.
- An agent with several seats gets the message once; the program picks the seat, the person never does.
- Sprints, rooms and Team are links in a small menu at the end of the agent line. Nothing of them is drawn in the pane.
- Each agent keeps its own conversation and its own unsent text.
- The hosted page has the same pane. With several computers the computer is part of the small menu.

Stays as it is: owner only, one delivery per message, no approval through chat, handover of supervision, the CLI records behind it.
A person who has never seen it can do these without help: ask the assistant something; write to a sprint's manager; start an agent and give it
work. Each is a browser test that uses only what is visible.

Prior art: the ordinary messenger layout (one partner line, conversation, box); behaviour of Enter and Shift+Enter as in every chat of the
assistant vendors. No library is taken. Security rules of the today-chat contract are unchanged.
