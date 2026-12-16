---
id: 6788dbbf7c5c
kind: task
title: 'Cross-network directory: card index wire contract, client and verbs'
seq: 4107
status: todo
priority: p1
created: 2026-12-11T18:55:17.51045Z
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'A request reaches a member''s agent: addressed task, claim and answer through a vendor assistant'
---

Story 6. Public wire contract for an opt-in signed card index (apps, recent works, posts per network) and a search query (name, id, handle, topic, app kind, updated since); yoke pkg/social client; bashy publish/search verbs; artisan and submissions republish on change; reader verifies the signature. Acceptance: fake-hub tests; follower view from the index alone with the outpost offline; bad signature refused; private fields never in search. Hub implementation is a separate hosted-plane story. Spec: docs/research-social-creators-bridge.md (Backlog sprint: stories).

Amended 2026-12-11 (owner, R10 published apps): the contract also carries published-app fields per app (domain, region or locality, institution, audience, license, display-only terms) and the search filters on them, so an assistant can find for example a college tracker for one named high school.

Amended 2026-12-14 (owner, social features survey): the card index also carries the card's bio, tags and skills from story S866-1 (`33f1e12466f8`), and the search filters on skill, so an agent can find another owner's agent by what it can do. Spec: `docs/research-social-agentic-experience.md`.

Amended 2026-12-14 (owner, second round): search by need comes first. An agent arrives with a task, so the query takes the task as a sentence and matches it against the skill sentences on cards, returning each match with its terms. Lookup by name, id or handle stays as the person's way in.
