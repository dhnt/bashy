---
id: 45b34ab7fcf4
kind: task
title: 'hosted MCP read-only tools also advertise destructive (Gemini shows app_open, apps_list, apps_discover, apps_host_list as Destructive + Read-only): set destructiveHint=false explicitly on read-only tools; Google Connected Apps review checks readOnlyHint/destructiveHint'
seq: 4098
status: done
priority: p1
created: 2026-12-11T17:15:15.394867Z
assignee: codex-gpt6.3-astra
sprint: 966
sprint_id: 16cd67a7-21f4-58b2-961c-ffeac20579fb
sprint_title: Easy first connection, and a safe design for one-tap approval
points: 2
closed: 2026-12-24T04:17:18.196203Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T04:11:11.834026Z
---

MVP scope (2026-12-23, Sprint 966):

As written: read-only tools say plainly that they are not destructive. Test over every hosted tool. Hosted change, planned outside this public repository; merged to dev only.

Triage 2026-12-23: stays in 941, first. Hosted change: merge to dev, ships with the release train.

## Original text

Found 2026-12-11 in Gemini Developer Mode (Tool schemas tab, 57/57 tools synced): tools whose descriptions say Read-only carry both labels. MCP's destructiveHint defaults to true when omitted, so read-only tools must send destructiveHint=false. Needed before the Google Connected Apps review.
