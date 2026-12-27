---
id: 65faf10403f7
kind: test
title: 'Owner end-to-end test: contracting and sprint bidding flow (A/O/C) through the vendor assistant'
seq: 4912
status: todo
priority: p1
created: 2026-12-19T20:48:03.080435Z
---

Triage 2026-12-23: next after Sprint 956, which builds and tests the cross-owner route this needs. Run it with stand-ins first, then the owner's own try.

## Original text

Owner, 2026-12-19: the owner tests the end-to-end flow for contracting and sprint bidding: an owner posts sprint work, a contractor bids and takes it, shapes the change from their vendor assistant, proposes it upstream from the chat (16bf3691) with the owner's go, and it merges through the sdlc lane. Record per step what worked, what blocked, and each blocker as a todo with evidence. Acceptance: the run is recorded on this card (pass, or the filed gaps).

Triage 2026-12-27: dependency on 16bf36912fd3 removed. Each story waited for the other. Run this first; if proposing upstream from the chat does not work, record it here as a gap, and that is what starts 16bf36912fd3. The first real paid job is c6d232c976a5 (Sprint 988).
