---
id: 49bf9b2037c1
kind: story
title: First inventory existing work, walk cross-outpost app access and compare prior art
seq: 5025
status: todo
priority: p3
created: 2026-12-22T10:25:15.913295Z
---

Backlog from Sprints 955 and 956 on 2026-12-23. The inventory for this workflow is in docs/sprint-956-master-execution-plan.md. The browser and guest walk remains.

## Original scope (background only)

First inventory Sprints 739, 788, 791, 846, 923, 927, 951 and 954 and their documents. Map each capability to a design, shipped behaviour, backlog item or gap. Reuse existing work. Start with docs/plan-apps-bridge-and-bashy-uri.md, docs/gating-model.md, docs/design-agent-identity-chain-taas.md and docs/design-agent-ui-portal.md. Preserve the bashy:// grammar, bashy open, the gate and the approval path from 923 and 927.

A person needed an SSH port forward to view their other outpost’s sprint board on the same LAN. The route limitations are inferred from code and await end-to-end verification.

Walk each route as an agent (CLI and MCP, capturing --json) and a person (browser). Cover a second owned outpost on and off the LAN, another owner’s outpost as a circle member, and a guest with only a link. Repeat each case from each vendor assistant. In one matrix record exact commands and browser steps, observed results, the path the bytes take (LAN, mesh or hosted relay), who gets in and who can answer a Needs-you item.

Compare identity-aware proxies, tailnet serve, device pairing, scheme links with an HTTPS twin and agent-to-agent protocols. Record licences, pitfalls, what to adopt or decline and why. Give the owner the matrix and a decision list before expanding scope.

Use sandbox end-to-end tests on the gate host, with a fake second owner and no human dependency. For subsequent changes, update applicable CONTRACT.md files first and run the hitl, chain-of-command and agent-identity judges as applicable for principal or front-door changes.

## First finding, 2026-12-22

Owner direction: “ideally even sprint/story filing should go through the taas, then the ssh route”. Try TaaS first and document SSH as the fallback.

The supervisor reported that `bashy remote call HOST todo --definition` from the other development outpost stopped at “remote call needs BASHY_FLEET_TOKEN” and usage. No cause or recovery command was given (bug #5028, 53adb5311130). The serving outpost had no todo or sprint offer. The caller had no mounts. No successful remote filing was established.

Include a same-owner sandbox case where an agent on outpost A files both a todo and a sprint story on outpost B through an offer and remote call. Record offer and mount setup, exact calls, identity and gate decisions, and verify both records on B. Identify the minimum setup the owner should need, without manually pasting an account bearer.

## Contradictions for the owner to settle

- Gate placement — docs/gating-model.md specifies one gate. The Sprint 788 wontfix inventory in docs/sprint-788-master-execution-plan.md reports that each channel checks for itself.
- Usage ledger — docs/design-agent-identity-chain-taas.md describes signed per-call records. The 2026-12-03 ruling in docs/sprint-740-master-execution-plan.md specifies hourly totals. Distinguish local recording from reporting.
- Addresses — docs/plan-apps-bridge-and-bashy-uri.md says WHERE is never a host. Compare remote call HOST NAME and the host-bearing files form.
- Credentials — compare the token rule excluding OS passwords with the outpost connect, outbound connect and console owner entry flows.
- Rendering — docs/plan-shapeware-facets-surfaces-runtime.md R8 keeps the view local. Compare the option of embedding a remote console from the original browser access proposal.
- Device authority — the console’s paired device cannot answer Needs-you items. Sprint 910 permits approval from an enrolled device. Clarify which evidence distinguishes them.
- Steering — compare the same-owner-only steering rule with the circle steering requested in todo 04bc82b80f56.

## Related work to reuse

- Sprint 923 covers bashy://, refer, open and gated, metered open (e0a54167c65d). Sprint 927 covers the desktop handler and HTTPS twin. Reuse the one reference and opening command.
- Sprint 910 covers one-tap approval from another enrolled device, including the browser of another owned outpost.
- Sprint 788 closed as wontfix on 2026-12-06. Its design was retained for the goal of members calling an owner’s tools. The walk must determine whether this sprint takes up that goal.
- Sprint 952 Needs-you #5018 (9d277f8f27fb, review/needs-you) covers grouping by outpost. Retain the links to 951 and 954 for the inventory.

## Proposed scope for owner review

Supervisor recommendation, awaiting owner confirmation. Apply “only data travels, each member shapes their own view”. No page is tunnelled between outposts. The local console and agent read the other outpost’s record through existing offers and metered remote calls at one gate. The same part draws the view locally. Actions return as typed calls through the gate and chain of command. Approval rights stay unchanged.

Owner reviews the plan before start. MVP includes 1 (#5025, walk first), 2 (#5026), 8 (#5027), A (#5029), B (#5030) and D (#5028). Everything else is a candidate for owner confirmation after the walk. Original items 3–7 are withdrawn. Run sandbox end-to-end tests on the gate host with fake owners and no live people. Update applicable CONTRACT.md files first. Run the relevant hitl, chain-of-command and agent-identity judges for changes to principals or the front door.

## Named case — supervise a remote sprint manager from start to exit

One supervisor on outpost A runs a full cycle for a sprint manager on outpost B under the same owner. After the initial go-ahead, no person types anything. Start a session, assign the brief, receive pushed progress without polling, route questions up the chain and answers back down, then request wrap-up and verify exit. Record evidence of delivery and completion at each step, including how the supervisor distinguishes a queued request from work begun. Use the existing sandbox and simulate decisions without changing approval authority.

The owner reported these gaps on 2026-12-22. Sessions started by hand. Steering returned only “queued”, so progress required polling a report file. The link needed an OS credential every hour. The gate detector blocked steering (45ac2f126). Exit required a chat command. Compare each step with the existing session and steering work before proposing changes.
