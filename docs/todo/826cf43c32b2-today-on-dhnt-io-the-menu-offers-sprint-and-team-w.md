---
id: 826cf43c32b2
kind: enhancement
title: 'Today on dhnt.io: the menu offers Sprint and Team, with the same pages as on the computer'
seq: 1798146338
status: todo
priority: p1
labels:
    - today
    - team
created: 2026-12-30T18:29:02.663862Z
sprint: 1006
sprint_id: 73990730-1310-5fd6-940e-73cb6b149ed5
sprint_title: Install the pages as an app from the browser (iPhone and Android)
---

Owner's request, 2026-12-30, after the first live use: the '...' menu of the chat on dhnt.io shows Sprints and Rooms. It should show Sprint and Team; rooms are nice to have, but Team matters more, because that is where agents are assigned to sprints. And the pages should reuse the same layout, or at least one consistent design.
Found: the menu already has a Team entry. It shows only what the computer has sent, and 'bashy ui push --default' sends sprint-done, sprint, meet and shape, never team. The sent pages are plain tables, not the Sprint and Team pages of bashy apps (team.html, board.html), and they are read-only.
To decide first, in the plan of the story: (a) the menu opens the computer's own Sprint and Team pages through the existing outpost connection, signed in as the owner: same page, live, and assigning works; or (b) the computer sends copies drawn by the same two page parts, read-only, and assigning is done by telling the assistant in the chat. Prefer (a) if the existing owner sign-in covers it with no new way in; a security review by another model is needed for (a). Do not build a second design of either page (CLAUDE.md, One UI part, every tool).
Done means: the menu order is Sprint, Team, then Rooms; both pages look like the ones on the computer, also at phone width; the owner can assign a member to a sprint from away, by page or by chat, and sees the result; a stranger and a member of the circle are refused; a copy, if one is shown, says when it was sent and the page says so when it is old. End-to-end test with a stand-in computer, no person needed.
Also check: on the dev computer 'bashy schedule list' shows 'engine: not running' and the next push at 2026-12-19, so the sent pages may be old.
