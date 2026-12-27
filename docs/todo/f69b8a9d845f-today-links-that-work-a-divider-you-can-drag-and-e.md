---
id: f69b8a9d845f
kind: bug
title: 'Today: links that work, a divider you can drag, and each agent''s model and level'
seq: 1798146068
status: done
priority: p1
created: 2026-12-26T01:05:36.714021Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T12:02:47.675364Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T01:34:29.422421Z
---

Owner, 2026-12-25, after trying the page. Three points.

1. Links. "Open rooms", "Open links" and "Open shaping" on the local page lead to the hosted site and its sign-in
   (`hubViewRoute` in the today engine). On the local page every link leads to the page on this computer (meet, sprint, shape);
   on the hosted page to the hosted one. A link with no page behind it is not drawn. Every link on Today is clicked in the test.
2. A divider between the left page and the chat that can be dragged. Standard window-splitter behaviour (WAI-ARIA): mouse, touch,
   arrow keys, double click resets. Works while the pointer is over the feed frame. Each side keeps a usable minimum. The choice is
   remembered on this device. On a narrow screen the two stay stacked and there is no divider. No draft, focus or scroll is lost.
3. Everywhere an agent is named to a person (chat, Team, Needs you, sprints on Today): name, tool, model, level, for example
   "Yara · Antigravity · Gemini 4 Carbon · L4". Display names come from the catalog, the level is added to the member record that
   `bashy team show --json` returns, and one shared part draws it. Unknown values are left out, never guessed.

Prior art: all three are common patterns; the console already has the pages, the catalog the names and bands. Nothing new is brought in.

## Added by the owner, 25 Dec: show only the page, or only the chat

Owner's words: "in addition to today feed/chat split resizable, make both easily closable to only show feed or only show chat on click."

Rules:
- Each side has one small, always visible close button. One click closes that side and the other takes the full width.
- While a side is closed, a clearly labelled button at that edge ("Show chat" / "Show page") brings it back with one click, at the width it had before.
- Both sides can never be closed at once.
- Closing only hides: the conversation, the draft, a running reply and the page's live updates go on, nothing reloads, no session stops. A new reply while the chat is closed shows a mark on "Show chat".
- The choice is remembered on this device, like the divider's place.
- On a narrow screen, where the two are stacked, the same buttons work.
- Works by keyboard; the buttons have names for screen readers; focus moves to the button that brings the side back, never to a hidden element.
- Same shared part on the hosted page.

Cases to add to the contract and test in a browser: close chat; close page; bring each back at the old width; reload keeps the choice; a draft and a reply in progress survive closing and reopening; the mark for a new reply; keyboard only; narrow screen.
