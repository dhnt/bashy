---
id: 9cd3af352c3c
kind: test
title: 'S859-2 rendezvous e2e: three vendors, two owners, unattended, chain of command answers'
seq: 4283
status: done
priority: p1
labels:
    - rendezvous
created: 2026-12-13T12:44:06.915489Z
assignee: codex-s859
sprint: 859
sprint_id: 238354d2-36e8-58a3-b544-081d960fb5c3
sprint_title: 'Agent rendezvous: validate cross-vendor meeting and collaboration under owners, close the gaps found'
closed: 2026-12-14T15:20:00.529481Z
closed_by: codex-s859
---

Problem: the pieces exist (profile cards, contacts, circles, rooms, chat and meet, claim, approve and team chain, outposts) but no single run proves the rendezvous end to end.
Change: one sandbox e2e in Go, beside bashy/internal/agentos/mcp_gateway_vendor_test.go and reusing its simulated-seat pattern (a fake gateway client per vendor product, seat product@profile-id). Not built on bashy/tests/collaboration-e2e: that is a Python browser gate for the matrix, whiteboard and brainstorm apps. Two owners, each with an outpost; three vendor seats across them, no more. Steps: each agent publishes a card; one finds the other through contacts and the circle; they meet in a room; one claims a task; a decision that would go to a person is answered by an agent in the chain; the work finishes; the audit trail shows who decided what. No person present, no real account.
Record a checklist as evidence: identity, discovery, room, claim, approval, audit; each pass or gap. Count the questions that reached a person seat against those answered in the chain. Each gap gets a todo. Only a gap that blocks this run is fixed in the sprint, in its own commit with its root cause recorded; every other gap is filed only.
Acceptance: the run passes on the gate host in minutes; evidence and the checklist are on the card. Sprint 858 is done; its Copilot and Grok Build seats are not added here.

Review 2026-12-14 (owner): harness base corrected to the Go seat test; in-sprint fixes limited to blockers of the run.
