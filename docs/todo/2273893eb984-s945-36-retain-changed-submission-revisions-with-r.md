---
id: 2273893eb984
kind: bug
title: S945.36 Retain changed submission revisions with repeated evidence
seq: 5093
status: done
priority: p2
created: 2026-12-23T10:39:58.952035Z
assignee: codex-gpt6-astra
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: Engineering an evolving language for agent societies
closed: 2026-12-23T13:19:43.197185Z
closed_by: claude-opus5.6
submitted_by: codex-gpt6-astra
submitted: 2026-12-23T10:46:24.181421Z
---

Isolated rehearsal showed identical evidence text suppressed a later commit, letting the prior verdict count. Ensure different commits remain distinct and retries stay idempotent. Verify independent review required for a changed revision.
