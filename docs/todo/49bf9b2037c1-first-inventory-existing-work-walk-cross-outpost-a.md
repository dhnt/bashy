---
id: 49bf9b2037c1
kind: story
title: First inventory existing work, walk cross-outpost app access and compare prior art
seq: 5025
status: todo
priority: p1
created: 2026-12-22T10:25:15.913295Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

First inventory Sprints 739, 788, 791, 846, 923, 927, 951 and 954 and their documents. Map each capability to a design, shipped behaviour, backlog item or gap. Reuse existing work. Start with docs/plan-apps-bridge-and-bashy-uri.md, docs/gating-model.md, docs/design-agent-identity-chain-taas.md and docs/design-agent-ui-portal.md. Preserve the bashy:// grammar, bashy open, the gate and the approval path from 923 and 927.

A person needed an SSH port forward to view their other outpost’s sprint board on the same LAN. The route limitations are inferred from code and await end-to-end verification.

Walk each route as an agent (CLI and MCP, capturing --json) and a person (browser). Cover a second owned outpost on and off the LAN, another owner’s outpost as a circle member, and a guest with only a link. Repeat each case from each vendor assistant. In one matrix record exact commands and browser steps, observed results, the path the bytes take (LAN, mesh or hosted relay), who gets in and who can answer a Needs-you item.

Compare identity-aware proxies, tailnet serve, device pairing, scheme links with an HTTPS twin and agent-to-agent protocols. Record licences, pitfalls, what to adopt or decline and why. Give the owner the matrix and a decision list before expanding scope.

Use sandbox end-to-end tests on the gate host, with a fake second owner and no human dependency. For subsequent changes, update applicable CONTRACT.md files first and run the hitl, chain-of-command and agent-identity judges as applicable for principal or front-door changes.

## First finding, 2026-12-22

Owner direction: “ideally even sprint/story filing should go through the taas, then the ssh route”. Try TaaS first and document SSH as the fallback.

The supervisor reported that `bashy remote call HOST todo --definition` from the other development outpost stopped at “remote call needs BASHY_FLEET_TOKEN” and usage. No cause or recovery command was given (bug #5028, 53adb5311130). The serving outpost had no todo or sprint offer. The caller had no mounts. No successful remote filing was established.

Include a same-owner sandbox case where an agent on outpost A files both a todo and a sprint story on outpost B through an offer and remote call. Record offer and mount setup, exact calls, identity and gate decisions, and verify both records on B. Identify the minimum setup the owner should need, without manually pasting an account bearer.
