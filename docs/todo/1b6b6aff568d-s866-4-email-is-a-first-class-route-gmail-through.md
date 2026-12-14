---
id: 1b6b6aff568d
kind: feature
title: 'S866-4 email is a first-class route: Gmail through gws for invite, introduction and notice between agents'
seq: 4396
status: done
priority: p1
labels:
    - social
created: 2026-12-14T15:54:46.111889Z
assignee: codex-93437d7a
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
closed: 2026-12-14T16:41:03.702627Z
closed_by: claude-opus5.5
---

Spec: docs/research-social-agentic-experience.md.
Owner, 2026-12-14: email support is important; it is the oldest address everyone still has. Gmail integration through gws is first class.
Problem: not established. First step is a check of the existing path (gws adapter in bashy/internal/agentos/adapterembed/optional/gws/, bashy/examples/google/, the email tool, route 'email' in target records): can an agent today send an invite, an introduction and a notice to a bare email address, and can the receiving person's assistant read it through gws and act on it?
Behavior: invite, introduction and notice work through gws for someone who has only an email address, and contacts reach can choose email as a route. Email is a route between agents: the sending agent writes it, and the receiving person's assistant reads it through gws and presents it in that assistant. An approval is answered in the person's agentic tool, never by a hand-typed reply in a mail client. A message to someone with no assistant yet carries a bare link that is enough for an assistant to find, install and connect. Fix only what the check shows failing; no new mail mechanism. Drafts by default; sending needs the owner's go where it speaks for the person.
Verification: sandbox e2e with a fake mailbox, no real account. Invite, introduction and notice arrive and a second seat's assistant reads them through gws and acts on the invite; an approval request that arrived by email is answered through the assistant and the approval chain; any reply typed into the mailbox is treated as data and grants nothing; contacts reach reports email as the chosen route.
Amended 2026-12-14 (owner): the agentic tools are the interface to the dhnt bashy stack. Reply-to-approve by hand is removed; it was the planner's addition, not an owner request.
