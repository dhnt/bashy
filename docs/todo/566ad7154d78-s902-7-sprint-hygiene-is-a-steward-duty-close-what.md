---
id: 566ad7154d78
kind: story
title: 'S902.7 Sprint hygiene is a steward duty: close what is done, flag what is idle, propose what to merge or supersede'
seq: 4689
status: ready
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T17:08:39.833152Z
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
prepared_by: claude-fable5.2
prepared: 2026-12-16T17:08:40.224833Z
prepared_digest: sha256:11fbe321ff914c4ceee7b64545e2ef02b483f0b79c8ef0eab65841539bd33ffb
---

Owner, 2026-12-16: 'there are a lot of sprints created since the start of this session, but none or a few closed. The steward or some agent should be responsible for closing sprints that are submitted or done. Clean up. Occasionally consolidate or supersede sprints to move forward.'

Measured that day on the dev box: 32 sprints created in two days; before a hand cleanup 8 were closed. Four sprints had every story accepted and merged and still read 'doing' (906, 907, 908, 911); one integration sprint was finished and open (909); two overlapped others and were folded by hand (896 into 897, 895 into 902).

Inspected: the steward's duties are gauges, genie, health, resource-alarm, supervise, temp-prune, triage, upkeep, wakeup. None closes or tidies sprints. 'sprint end' and 'sprint move N done' exist; the upkeep plan lists a backlog pass (S15) that was never sprinted.

Just enough, one duty, on the steward's existing schedule:
1. Close: a sprint whose stories are all done and whose work is merged and pinned is ended by its manager; if no manager holds it, the steward ends it and records why. Under the closing rule this needs no person.
2. Chase: a sprint with submitted stories and no review after the stall time, or with no holder and open stories, gets a manager or is parked with the reason.
3. Propose: sprints that overlap (same plan document, same stories' files, one waiting on another) or have had no progress for a set time are listed with a proposal: merge into, supersede by, split, or drop. The steward applies a merge or supersede itself when both are its own outpost's and no story is in progress; otherwise it goes up one level. Every move is recorded on both cards.
4. Report: the hourly line gains open sprints, closed today, ready to close, idle.
Reuse the board's records and the existing verbs; no new store.

Acceptance: sandbox with stand-in sprints: a finished sprint is closed without a person; a sprint with an unreviewed submission is chased; two overlapping sprints produce one proposal and, when idle, are merged with both cards saying so; nothing with a story in progress is moved.
