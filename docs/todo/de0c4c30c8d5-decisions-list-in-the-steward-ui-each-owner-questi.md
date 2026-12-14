---
id: de0c4c30c8d5
kind: feature
title: 'Decisions list in the Steward UI: each owner question is a card with the recommendation and one-click answers'
seq: 4452
status: todo
priority: p1
created: 2026-12-14T23:16:22.770667Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
---

Order: first; independent. After Sprint 874 (the dashboard in the Steward app). Repos: yoke (pkg/meet/web Steward app, pkg/webconsole), bashy if a verb is missing.
Owner 2026-12-14, agreed from the brainstorm: every stop that day was a go or no-go from the owner (approve the pitch, confirm a priority, confirm which session), asked as a paragraph and answered by typing.
Check first what exists: bashy approve request/allow/deny, the board's needs-you, POST /api/sprint/needs/{id}, bashy ask. Reuse them; add no second queue.
Change: the Steward window lists open owner questions above the chat: title, who asks, the sprint or todo it holds up, the options, the recommended one marked, and age. One click answers (allow, deny, or a named option); Other opens the chat box prefilled. The answer runs the existing verb and the card shows that command. An answered card leaves the list and the asking agent is woken. The main agent's guidance (skill supervisor) says: ask the owner only through bashy approve request with --option and --recommend, never as prose in the chat.
Acceptance: handler and component tests: a request with three options renders with the recommendation marked; a click records the decision and wakes the requester; owner-only. Sandbox e2e: a fake supervisor asks, a stand-in person clicks, the supervisor proceeds.

OWNER RULE 2026-12-14 (portable to the dhnt.io hub later): everything on the dashboard is a gauge. This item is one too: a compact cue (an image or symbol, a value or count, a level) that links to its detail. The detail described above is what the link opens; it is not laid out on the dashboard itself. The gauge is data from the gauge record (story "One gauge record"); the Steward app only draws it.
