---
id: d22e7cd95812
kind: enhancement
title: 'Today: starting an agent asks which sprint, with number, title and a short description, not a folder name'
seq: 1798146074
status: done
priority: p1
created: 2026-12-26T03:40:41.867115Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T04:40:34.091079Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T04:37:38.455708Z
---

Owner, 2026-12-25, trying the page: "the title is cryptic without the sprint number and title/details, maybe it could be a dropdown of
sprint number - title/topic and the short description, ellipsis of the content for example?"

Cause: the "Start in" choice for an agent that is not running lists every folder a sprint ever used, by folder name. On the owner's
computer that is about 16 entries, several with the same name, many of them old working copies. Nothing says what the work is.

What the person sees instead
1. "NAME is not running. Work on [choose]". The list shows open sprints: first line "986 · TITLE", second line the goal in one
   line, cut with an ellipsis; the full text on hover and for a screen reader. No goal on the card: only the first line.
2. Order: sprints in progress first, then review, then backlog, newest first in each. Closed sprints are not listed. Typing filters by number or words.
   Use the list the agent chooser already uses; no second list part.
3. The last entry, always there: "Something new, no sprint yet". It starts in the folder last used on this page, else the main
   checkout. Only for this entry a small "Folder" choice is shown, without temporary working copies.
4. A chosen sprint sets the folder from its card; the page does not ask. A folder that is gone gives a plain message, nothing starts.
5. The new session is told the chosen sprint (number, title, how to read the card) with the person's first message, and that text
   is visible in the conversation. Choosing a sprint does NOT make the agent its manager or supervisor and changes nothing on the card.
6. The last choice is remembered per agent. Works at phone width, by keyboard, light and dark.

Data: the sprint card (id, uuid, title, primary_goal, column, story_roots), read by the existing owner-only route; no absolute path
goes to the browser. The server resolves the sprint itself and refuses a closed or unknown one. The hosted page cannot start agents
and does not change.

Contract first: assertions for the list's text and order, closed sprints left out, a missing goal, a missing folder, "Something new",
the first message carrying the sprint, the card unchanged after a start. Red first, then the code, then the today-chat judge.
