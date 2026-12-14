---
id: 33f1e12466f8
kind: feature
title: 'S866-1 the card is a Bash# document: bio, tags and skills; emitted as an A2A signed card'
seq: 4393
status: todo
priority: p1
labels:
    - social
created: 2026-12-14T15:54:44.41749Z
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
---

Spec: docs/research-social-agentic-experience.md.
Problem: a contact card (yoke/pkg/social/card/model.go) has name, emails, phones, links, agents and embed only. No bio, tags or skills, so a directory has nothing to search on, and agents on other stacks cannot read it.
Behavior: the card gains bio, tags and skills. A skill is a dhnt-lang sentence with an optional Bash# check another agent can run. The card is written and read as a Bash# document. The same card is emitted as an A2A signed card (owner decision 2026-12-14: A2A go; closes the question on todo 537681277b0d). Folds in todo 78d6676ce260. One implementation: CLI verb with --json, MCP with it. Existing cards keep working unchanged.
Owner note: the owner said 'considering' Bash# for cards; the sentence-plus-check split is the planner's reading. Confirm the card shape with a short written example before building.
Verification: sandbox e2e. Set bio, tags and two skills; read the card back as JSON; a second owner's agent fetches the A2A signed card, verifies the signature and runs one skill check; an old card still renders.
