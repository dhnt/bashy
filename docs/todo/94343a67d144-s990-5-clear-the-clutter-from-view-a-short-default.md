---
id: 94343a67d144
kind: refactor
title: 'S990.5 Clear the clutter from view: a short default list, the rest by search; overlapping verbs share one implementation'
seq: 1798146080
status: done
priority: p2
created: 2026-12-26T04:12:53.652377Z
assignee: claude-opus5.6
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-26T17:22:55.077787Z
closed_by: claude-opus5.6
---

Four jobs are listed in the plan: messages, who leads work, people and groups, singular and plural names. Owner, 2026-12-25: many yoke verbs are clutter. Every command stays available by name; levels differ only in packaging, caching and loading, so nothing is retired. (1) The default list and help show the included set; search finds all. (2) A proposal with use counts for verbs that do the same job; no name changes before the owner chooses; old names keep working.

Plan: docs/plan-empty-shell-and-optional.md

**Proposal for the owner (2026-12-26).** Counts are in "Ready to build" in the plan. Merge nothing; leave the hardly used verbs out of the default list. Singular and plural names already share one command. Part (1) can be built without waiting for this answer.

**Owner's answer (Today, 2026-12-26, relayed by the release supervisor):** yes to the proposal. No commands are merged; the hardly used ones only leave the default list, as built (bashy 591e5e403). The 60 MB goal does not apply to this tag.
