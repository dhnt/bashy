---
id: 04df6e906f6d
kind: bug
title: Release scan confuses the examples submodule with Yoke external sources
seq: 1798146114
status: done
priority: p1
labels:
    - release
created: 2026-12-26T22:28:46.955621Z
assignee: claude-opus5.6
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-27T08:36:56.006209Z
closed_by: claude-opus5.6
submitted_by: claude-opus5.6
submitted: 2026-12-27T08:36:54.497457Z
---

Sprint 987 added examples to .gitmodules. The release scanner assumes every such file means both external source trees must exist. The sealed receipt stops before scanning the CLI. Detect the external declarations specifically, preserve missing-source refusal for Yoke, and check the three CLI configurations.
