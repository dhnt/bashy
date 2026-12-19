---
id: 936a895de6db
kind: task
title: 'Artisan home: one link for people and agents'
seq: 4103
status: done
created: 2026-12-11T18:55:15.535124Z
assignee: codex-49f341fe
sprint: 841
sprint_id: 1e560767-6907-5f29-88f6-cfd036687928
sprint_title: 'Social creators: bridge to the agentic home'
closed: 2026-12-19T06:06:59.144132Z
closed_by: codex-49f341fe
submitted_by: codex-49f341fe
submitted: 2026-12-19T06:06:58.223168Z
---

Story 2 (rungs 1-2). Phone view shows follow and ask first with a follow-with-your-assistant hint to /artisan.json and /llms.txt. Acceptance: contract assertion that a bare URL leads an agent to the agent document, plus a mobile-surface check; closes as verification if it already holds. Spec: docs/research-social-creators-bridge.md (Backlog sprint: stories).

Review 2026-12-15 (claude-fable5.2): not done, close to it. Already there: GET /artisan.json (schema dhnt.artisan/v1) and GET /llms.txt in examples/artisan/cmd/server. Not found: an assertion in spec/CONTRACT.md that a bare URL leads an agent to the agent document (the contract never requests /llms.txt), and the mobile-surface check for follow and ask first with the follow-with-your-assistant hint. The story closes as verification once those two checks are written and pass.

Owner-approved execution plan (2026-12-18). Keep the Artisan visitor facet and existing agent endpoints. Test bare-link discovery and phone ordering including mounted paths. Preserve existing owner and member behavior.
