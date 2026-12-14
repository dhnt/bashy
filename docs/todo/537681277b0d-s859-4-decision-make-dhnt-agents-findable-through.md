---
id: 537681277b0d
kind: spike
title: 'S859-4 decision: make dhnt agents findable through A2A cards and one public registry'
seq: 4285
status: done
priority: p2
labels:
    - rendezvous
created: 2026-12-13T12:44:07.880853Z
assignee: codex-s859
sprint: 859
sprint_id: 238354d2-36e8-58a3-b544-081d960fb5c3
sprint_title: 'Agent rendezvous: validate cross-vendor meeting and collaboration under owners, close the gaps found'
closed: 2026-12-14T15:15:08.856968Z
closed_by: codex-s859
---

Problem: discovery today is inside dhnt (contacts, circles, the profile card). The outside world settled on A2A 1.0 agent cards, with AGNTCY and NANDA as directories. An inbound A2A server adapter was closed wontfix in Sprint 679 (todo 37acc22170b3), so this is a decision, not a build.
Change: a short decision record: can the existing profile card be emitted as an A2A agent card (bashy profile card show with a format option) and listed in one directory, with consent per card and nothing executable exposed; what it costs; what it risks. Recommend go or no-go for the owner.

Owner direction (2026-12-13): bashy should have better A2A support if A2A becomes popular and well accepted. So this record also states the adoption evidence (who ships A2A 1.0, which supported vendor tools speak it) and the trigger at which the Sprint 679 wontfix on the inbound adapter is reopened. Proposed split: A2A for being found and reached; dhnt-lang for the work after agents meet.

Acceptance: the decision record is on the card with a go or no-go recommendation, and the question is filed to the owner with bashy ask. The story closes with the ask pending (owner, 2026-12-14); the sprint does not wait for the answer. A build story is filed only when the owner answers go.

Owner answer (2026-12-14): **go**. A2A signed cards are the format for being found and reached; dhnt-lang carries the work afterwards. The build is story S866-1 (`33f1e12466f8`) in the sprint "find, trust, work"; spec `docs/research-social-agentic-experience.md`. The Sprint 679 inbound adapter (`37acc22170b3`) is not reopened by this answer.
