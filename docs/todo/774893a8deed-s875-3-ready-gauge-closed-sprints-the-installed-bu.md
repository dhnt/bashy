---
id: 774893a8deed
kind: feature
title: 'S875-3 Ready gauge: closed sprints the installed build contains and the owner has not tested'
seq: 4455
status: done
priority: p1
created: 2026-12-14T23:21:25.355019Z
assignee: codex-18e8febc
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, a manager on request from the dispatcher, see a stalled session'
closed: 2026-12-15T00:20:36.22706Z
closed_by: claude-fable5.2
---

Trimmed by the supervisor 2026-12-14. Order: after S875-1; parallel with 2 and 4. Repos: yoke (pkg/board), bashy.
Check first: how the installed bashy reports the commit it was built from (vcs.revision is read in internal/agentos), the commits recorded on accepted stories, sprint done state.
Change:
- bashy sprint ready [--json]: sprints in done that are not marked tested, each with its title, its acceptance text (that is what to try; nothing new is written), and contained: true when every commit named in its accepted stories is an ancestor of the commit the installed build was made from, computed from the repositories, else false with what is missing and the command that installs it (bashy update). bashy sprint ready N --tested records it on the card thread and takes it off the list.
- A ready panel on the board from the same function, and one entry in the gauge table (cue ready, value = count ready and contained, level notice; a sprint closed but not contained raises it to warning). The detail opens the list.
- Skill supervisor: report a sprint ready for the owner's test only when it is contained.
Left out: a tested note that files a todo (the owner says it in the chat), authored what-to-try text, installing at close.
Acceptance: tests with fixture repositories: contained, not contained with the missing commit named, tested removes it; evaluator test for the entry.
