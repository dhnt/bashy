---
id: 2c13dcc88d89
kind: doc
title: 'S858-6 kb rule for agents: one word, vendor first, built-in as fallback'
seq: 4280
status: done
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:12.231719Z
assignee: codex-fe457f28
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Grok Build front doors; one word, vendor first
closed: 2026-12-14T12:19:54.633079Z
closed_by: codex-fe457f28
---

Owner direction 2026-12-13. bashy is the common entry: one dhnt-lang word or sentence per capability, the same in every supported tool. Resolution order behind the word: the current tool's own feature when it exists and the person has it enabled; then another vendor's feature reachable in the person's fleet or circle (cross-vendor mix and match over outposts and team spaces); then the bashy built-in. A built-in that a supported vendor already covers gets new work only to fill a gap in some supported vendor.
Change: one kb default page stating the rule, citing the existing mechanisms (the commands block of a fleet tool file; chooseSearchProvider in bashy/internal/agentos/search_provider.go). No new code.
Acceptance: page ships in bashy/kb/defaults/pages and is found by bashy kb search 'vendor first'.
