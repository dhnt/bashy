---
id: a270b978b37b
kind: feature
title: 'R3: mount bashy prune, the overview of what can be freed'
seq: 3617
status: done
priority: p1
created: 2026-12-04T22:54:57.039714Z
assignee: muse-spark1.3
sprint: 793
sprint_id: 7dd26da5-18d7-58ca-b5fe-bcdf301c763e
sprint_title: 'Message retention: keep forever, prune by date and fields'
points: 2
closed: 2026-12-23T20:47:44.016229Z
closed_by: muse-spark1.3
submitted_by: muse-spark1.3
submitted: 2026-12-23T20:35:05.383988Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

FIRST story of the sprint. Mount bare `bashy prune` (rods.NewOverviewCommand exists; it is only not mounted), so an agent sees every noun with count, size and the command that frees it. The mb and room nouns join it when 9b2455a9 lands. MCP comes from the cobra schema; add no separate tool.
Acceptance: `bashy prune --json` lists the registered nouns with counts and sizes on fixtures and removes nothing; plain text shows the same.
Cut: the runbook, and the meet and chat nouns.

## Original scope (background only)

Mount bare bashy prune (rods.NewOverviewCommand; today 'command not found') with the message nouns registered, so it lists every noun with count, size and the command that frees it; exposed as an MCP tool from the cobra schema; a kb runbook 'free disk by pruning messages' (Bash# skill-script per the languages rule). Acceptance: bashy prune --json lists mb, room, meet, chat with counts and sizes on fixtures; the MCP tool list includes it; the runbook's commands run as written. See docs/design-message-retention-prune.md.
