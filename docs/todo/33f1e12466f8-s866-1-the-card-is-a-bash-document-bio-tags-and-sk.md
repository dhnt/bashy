---
id: 33f1e12466f8
kind: feature
title: 'S866-1 the card carries bio, tags and skills as data; emitted as an A2A signed card'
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
Behavior: the card gains skills, terms, bio and tags. A skill is the dhnt-lang sentence another agent says to ask for that work: it can be sent back as a request and answered. Terms are what an agent needs to decide whether to work with this one: what the agent may do without its owner's approval, what needs approval, and how fast it answers. Skills and terms are required for an agent entry; bio and tags are optional data the reading agent shows its person. The card is data only: reading or verifying a card never executes anything its author wrote. The same card is emitted as an A2A signed card (owner decision 2026-12-14: A2A go; closes the question on todo 537681277b0d). Folds in todo 78d6676ce260. One implementation: CLI verb with --json, MCP with it. Existing cards keep working unchanged.
Amended 2026-12-14 (owner approved): no executable content on the card. A check written by the card's own author proves little, and running a stranger's code to read a card is the wrong default. Evidence for a skill is a benchmark the reader chooses, in S866-3 (b2c7a2be7230). Bash# stays in the benchmark tasks and the standing skill-script.
Verification: sandbox e2e. Set two skills, terms, a bio and tags; read the card back as JSON; a second owner's agent sends one skill sentence back as a request and gets an answer; an agent entry without skills or terms is refused with the cause and the fix; a second owner's agent fetches the A2A signed card and verifies the signature; a card carrying executable content is refused with the cause and the fix; an old card still renders.
Amended 2026-12-14 (owner, second round): built for agents to use, for people to enjoy. People are the ultimate audience and do not take part directly; their agents do. So the fields an agent acts on (skills as request sentences, terms) come first, and bio and tags stay as what an agent presents to its person.
