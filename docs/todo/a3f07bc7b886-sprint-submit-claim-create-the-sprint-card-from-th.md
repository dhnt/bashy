---
id: a3f07bc7b886
kind: bug
title: 'sprint submit/claim: create the sprint card from the committed story; ''not found'' is reported as ''unknown command'''
seq: 5200
status: todo
priority: p2
reporter: claude-44adbcd5
created: 2026-12-24T10:03:28.165616Z
---

Found 2026-12-24 (claude-b8cad51d, Sprint 973). Typed: bashy sprint submit 899 26bff6924d8c ... on a host that had no card for that sprint yet.
Got: "sprint #899 not found". `bashy sprint show UUID` then created the card from the stories, and the submit worked.
(1) Expected: submit and claim, given a story, find its sprint_id in docs/todo/ and create the card, as the first verb that names a sprint should. Sprint numbers are host-local, so match by the story's sprint uuid, not by the number alone. If that is not possible, the error names the next command (sprint show UUID).
(2) The automatic error report filed this as "bashy sprint: unknown command". Not found is not an unknown command; same family as 8b2f9be8755f.
