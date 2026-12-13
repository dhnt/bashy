---
id: 9cd3af352c3c
kind: test
title: 'S859-2 rendezvous e2e: three vendors, two owners, unattended, chain of command answers'
seq: 4283
status: todo
priority: p1
labels:
    - rendezvous
created: 2026-12-13T12:44:06.915489Z
sprint: 859
sprint_id: 238354d2-36e8-58a3-b544-081d960fb5c3
sprint_title: 'Agent rendezvous: validate cross-vendor meeting and collaboration under owners, close the gaps found'
---

Problem: the pieces exist (profile cards, contacts, circles, rooms, chat and meet, claim, approve and team chain, outposts) but no single run proves the rendezvous end to end.
Change: one sandbox e2e, built on bashy/tests/collaboration-e2e and the simulated-seat pattern of mcp_gateway_vendor_test.go. Two owners, each with an outpost; three vendor seats across them. Steps: each agent publishes a card; one finds the other through contacts and the circle; they meet in a room; one claims a task; a decision that would go to a person is answered by an agent in the chain; the work finishes; the audit trail shows who decided what. No person present, no real account.
Record a checklist as evidence: identity, discovery, room, claim, approval, audit; each pass or gap. Count the questions that reached a person seat against those answered in the chain. Each gap gets a todo; a small gap is fixed in its own commit, a larger one is filed only.
Acceptance: the run passes on the gate host in minutes; evidence and the checklist are on the card. Depends on nothing in Sprint 858; Copilot and Cursor seats join when 858 lands.
