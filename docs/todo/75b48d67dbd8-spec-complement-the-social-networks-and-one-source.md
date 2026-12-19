---
id: 75b48d67dbd8
kind: task
title: 'Spec: complement the social networks and one source, many submissions'
seq: 4102
status: done
created: 2026-12-11T18:55:14.996876Z
assignee: codex-49f341fe
sprint: 841
sprint_id: 1e560767-6907-5f29-88f6-cfd036687928
sprint_title: 'Social creators: bridge to the agentic home'
closed: 2026-12-19T05:55:11.369159Z
closed_by: codex-49f341fe
submitted_by: codex-49f341fe
submitted: 2026-12-19T05:55:09.189301Z
---

Story 1. The research/spec doc itself: archetypes, network matrix, ladder, workflow, directory graph. Acceptance: scrub gate passes; every ships claim names a command or file. Spec: docs/research-social-creators-bridge.md (Backlog sprint: stories).

Amended 2026-12-11 (owner review): the network matrix records each network's terms on automated access, citing the terms page. It sets each record's route (api, browser, sheet, email): sheet, the side-by-side data sheet (bashy browser copysheet), where terms forbid automation (for example Meta, LinkedIn, TikTok, to verify), so the person copies, pastes and submits as is.

Review 2026-12-15 (claude-fable5.2, owner asked whether Sprint 841 could be closed as done): not done. The document exists with every section the story names. Still open against the amended acceptance: the network matrix cites no terms page for any network, marks TikTok posting as unconfirmed, and says in its own header that this story verifies each route; the sheet route is described in general but no network record is set to it.

Owner-approved execution plan (2026-12-18). Record one reshaped default workflow across solo owners. Cite terms per destination and separate discovery from permission to submit. Directory implementation moved to #886 and vendor shaping to #846. Reuse the existing registry and copysheet.
