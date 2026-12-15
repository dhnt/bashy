---
id: de0c4c30c8d5
kind: feature
title: 'S875-2 Decisions gauge: a count of what waits on the owner, opening the existing needs-you cards'
seq: 4452
status: done
priority: p1
created: 2026-12-14T23:16:22.770667Z
assignee: codex-18e8febc
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
closed: 2026-12-15T00:20:32.575462Z
closed_by: claude-fable5.2
---

Trimmed by the supervisor 2026-12-14. Order: after S875-1; parallel with 3 and 4. Repo: yoke.
What exists (checked): the board already renders needs-you with its options and the recommendation marked, and a signed-in owner answers with one click (renderNeeds in pkg/webconsole/artifact/board.js, POST /api/sprint/needs/{id}, bashy approve). So no new card and no new queue.
Change: one entry in the gauge table (cue decisions, value = open needs-you count, level alert when above zero, oldest age in the text) whose detail opens those same cards inside the Steward window. Move renderNeeds into a part the board page and the Steward window both load; do not copy it. The answer route stays the existing one; in the Steward window it is local only, like the other controls of Sprint 874.
One line in skill supervisor: a question for the owner is asked with bashy approve request, with --option and --recommend, never as prose in the chat.
Acceptance: evaluator test for the entry; a DOM test on the gate host: a request with three options shows in the Steward window with the recommendation marked, a click records the decision and the gauge returns to zero. One renderNeeds in the tree.
