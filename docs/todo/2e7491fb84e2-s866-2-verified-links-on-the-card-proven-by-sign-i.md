---
id: 2e7491fb84e2
kind: feature
title: 'S866-2 verified links on the card: proven by sign-in or a public backlink'
seq: 4394
status: done
priority: p1
labels:
    - social
created: 2026-12-14T15:54:45.000189Z
assignee: codex-93437d7a
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
closed: 2026-12-14T16:41:07.616621Z
closed_by: claude-opus5.5
---

Spec: docs/research-social-agentic-experience.md.
Problem: card links are free text and never checked, so a claimed GitHub, LinkedIn, Facebook or Google identity proves nothing.
Behavior: a link is marked verified when proven by sign-in with that provider at the hub, or by a public backlink to the card (for example a GitHub profile README or a bio link). An unproven link stays and is labelled self-claimed. Re-check on demand; a removed backlink drops to self-claimed. No scraping and no reading of member data; a network whose terms forbid automated reads uses sign-in only. Reuses the backlink rule in docs/research-social-creators-bridge.md.
Depends on: S866-1 (card), S866-5 for the Facebook sign-in proof.
Verification: sandbox e2e with fake providers. One link verified by sign-in, one by backlink, one self-claimed; removing the backlink changes the label; the card JSON carries the state and how it was proven.
