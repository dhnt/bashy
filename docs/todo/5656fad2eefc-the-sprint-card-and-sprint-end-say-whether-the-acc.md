---
id: 5656fad2eefc
kind: story
title: The sprint card and sprint end say whether the acceptance holds, apart from the story count
seq: 4623
status: todo
priority: p1
labels:
    - chain-of-command
reporter: claude-fable5.2
created: 2026-12-16T04:15:46.250025Z
sprint: 895
sprint_id: 328bb79b-66e5-55e5-978a-a529fedbaa7e
sprint_title: 'Every level watches the work it assigned: nudge, step in, reassign'
---

Owner rule 2026-12-16: a sprint closes on its acceptance, not on its story count (shipped as guidance in bashy 0c9d0a86: kb who-decides-what rule 1, skills sprint.md 'Closing a sprint').

The tool still invites the mistake. The card's primary line reads 'N/N stories closed', and with closes now delegated to managers a card at 1/1 looks finished. Sprint 889 is the case: its one story (write the end-to-end row) is closed; its acceptance (all eight steps pass) is not met, four steps being owned by Sprints 887, 890 and 842.

Just enough:
1. The card shows acceptance as its own line: not checked, holds (with the evidence reference), or does not hold (with what is missing), beside the story count and never derived from it.
2. 'sprint end' on a sprint whose acceptance is not recorded as holding is refused, and the refusal names the routes: record the evidence, file the missing stories, park with the sprints it waits on, or change the acceptance with a reason.
3. A parked sprint records the sprints it waits on, and when one of them ends the card says the acceptance is due for a re-run (a note to the steward; no automatic run).
Reuse the existing goal checklist and evidence fields; no new store.

Acceptance: sandbox test: a sprint with all stories closed and no acceptance evidence cannot be ended and its card says so; with evidence it ends; a parked sprint is flagged when a sprint it waits on ends.
