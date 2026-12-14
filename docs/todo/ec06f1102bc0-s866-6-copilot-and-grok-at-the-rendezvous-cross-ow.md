---
id: ec06f1102bc0
kind: test
title: 'S866-6 Copilot and Grok at the rendezvous: cross-owner check and Copilot gateway sign-in'
seq: 4398
status: done
priority: p2
labels:
    - social
created: 2026-12-14T15:54:47.250193Z
assignee: codex-93437d7a
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
closed: 2026-12-14T17:05:05.814637Z
closed_by: claude-opus5.5
---

Spec: docs/research-social-agentic-experience.md.
Problem: Sprint 858 wired Copilot and Grok (install-agent, session detection, fleet tool definitions). The Sprint 859 cross-owner rendezvous check ran with other seats only, and bashy/internal/agentos/connect_recipes.yaml marks Copilot's OAuth as unverified.
Behavior: add both seats to the existing Sprint 859 check and verify Copilot's gateway sign-in. Fix only what fails; no new mechanism. A signed-out venue is a venue failure and is not worked around.
Verification: the Sprint 859 checks pass with a Copilot seat and a Grok seat under separate owners, with fixture-name evidence; the recipe's level note is updated to what was verified.
