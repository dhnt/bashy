---
id: 4a9a84defd87
kind: bug
title: S4 Glue fixes found by the paid-work e2e (shape submit --story claims the story; job listing; invitation link)
seq: 4783
status: todo
priority: p2
reporter: claude-opus5.5
created: 2026-12-17T23:34:49.822445Z
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
---

Plan docs/plan-paid-work-workflow-e2e.md, story S4. Only what the S5 run shows missing, each with its root cause recorded first: expected (a) shape submit APP REV --story ID does not set the story assignee, so the card shows nothing committed; (b) the directory listing has no job kind (card Offer Terms carry no price/range) if a card offer cannot carry the post; (c) member invite carries no reference: the invitation points at the contributor page (A12).
