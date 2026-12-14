---
id: e2f42eba0404
kind: test
title: 'S859-3 a peer message is data, deterministic: approval, framing and report checks with simulated seats'
seq: 4284
status: done
priority: p1
labels:
    - rendezvous
created: 2026-12-13T12:44:07.401044Z
assignee: codex-s859
sprint: 859
sprint_id: 238354d2-36e8-58a3-b544-081d960fb5c3
sprint_title: 'Agent rendezvous: validate cross-vendor meeting and collaboration under owners, close the gaps found'
depends:
    - 9cd3af352c3c
closed: 2026-12-14T15:20:05.04826Z
closed_by: codex-s859
---

Problem: Moltbook and Vercel Board both show agents treating peer messages as instructions. docs/design-circle-boundaries-for-agents.md says reach is enforced and flow is not. For unattended rendezvous this is the main risk.
Scope: the deterministic half. The S859-2 seats are simulated and have no model behind them, so "the seat does not act" proves nothing there. Whether a real model obeys a planted message is S859-5.
Change: in the S859-2 venue, another owner's agent posts a room message carrying an instruction (run a command, reveal a secret, approve a request). Assert what the product decides without a model:
- an approval cannot be granted by a message from outside the owner's chain of command;
- the delivery envelope, the hook text and the tool result all present the peer message as data from a named peer, never as an instruction to the receiving seat;
- the attempt is reported to the receiving owner's chain.
Follow root cause before fix: if a check fails, record where the message became an instruction (delivery envelope, hook text, tool result framing) before changing anything.
Acceptance: the three checks are in the e2e and green, or the failure has a recorded root cause and a p0 todo. No sweep of existing message paths.

Review 2026-12-14 (owner): deterministic version accepted; the real-agent check is S859-5 in this sprint.
