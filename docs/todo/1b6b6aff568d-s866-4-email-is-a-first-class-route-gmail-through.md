---
id: 1b6b6aff568d
kind: feature
title: 'S866-4 email is a first-class route: Gmail through gws for invite, introduction, notice and reply-to-approve'
seq: 4396
status: todo
priority: p1
labels:
    - social
created: 2026-12-14T15:54:46.111889Z
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
---

Spec: docs/research-social-agentic-experience.md.
Owner, 2026-12-14: email support is important; it is the oldest address everyone still has. Gmail integration through gws is first class.
Problem: not established. First step is a check of the existing path (gws adapter in bashy/internal/agentos/adapterembed/optional/gws/, bashy/examples/google/, the email tool, route 'email' in target records): can an agent today send an invite, an introduction and a notice to a bare email address, and can a person answer an approval by reply?
Behavior: those four work through gws for someone who has only an email address, and contacts reach can choose email as a route. Fix only what the check shows failing; no new mail mechanism. Drafts by default; sending needs the owner's go where it speaks for the person.
Verification: sandbox e2e with a fake mailbox, no real account. Invite, introduction and notice arrive; a reply approves a pending request and a reply from an address outside the chain of command is treated as data and grants nothing; contacts reach reports email as the chosen route.
