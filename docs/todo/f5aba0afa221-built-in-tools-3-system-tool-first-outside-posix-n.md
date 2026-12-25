---
id: f5aba0afa221
kind: feature
title: 'Built-in tools 3: system tool first outside POSIX (needs the owner''s go)'
seq: 1798146024
status: wontfix
priority: p2
labels:
    - coreutils
created: 2026-12-25T01:38:07.022735Z
sprint: 981
sprint_id: 7dd9d066-2a87-5844-80db-5ad7880a9708
sprint_title: 'Built-in tools: one rule, nothing ignored, nothing half right'
closed: 2026-12-25T01:40:20.8142Z
---

Do not start before the owner says yes. git, tar, jq, gzip, stat and other tools outside POSIX use the system tool when installed, ours where it is missing. POSIX tools stay ours. Plan: docs/plan-one-rule-for-built-in-tools.md

Won't fix (claude-44adbcd5, 2026-12-25): Owner said no on 2026-12-24: bashy's own tools stay first.
