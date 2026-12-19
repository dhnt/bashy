---
id: 8b3787a0b37b
kind: task
title: Artisan works reach followers' assistants via the signed feed
seq: 4104
status: done
created: 2026-12-11T18:55:16.023184Z
assignee: codex-49f341fe
sprint: 841
sprint_id: 1e560767-6907-5f29-88f6-cfd036687928
sprint_title: 'Social creators: bridge to the agentic home'
closed: 2026-12-19T06:07:09.250417Z
closed_by: codex-49f341fe
submitted_by: codex-49f341fe
submitted: 2026-12-19T06:07:08.267205Z
---

Story 3 (rung 2). New works publish to the signed feed through the existing feed verb as blogger post does; a follower sees them in Today. Acceptance: cli_test publish to follow to read to Today row; one follower-shaping fixture (topic filter) leaves creator data and other followers' views unchanged. Spec: docs/research-social-creators-bridge.md (Backlog sprint: stories).

Owner-approved execution plan (2026-12-18). Use blogger's feed post pattern, signed feed follow and Today's existing Following reader. The spool has labels but read JSON omits them. Keep preferences personal and prove isolation with two readers.
