---
id: b409deb98456
kind: story
title: 'Call a command on your other outpost: owner-only offers, nothing pasted'
seq: 5029
status: done
priority: p1
created: 2026-12-22T10:34:46.138242Z
assignee: codex-gpt6.3-astra
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Agents work together across vendors, owners and outposts: sprint and work sessions as a service'
points: 5
closed: 2026-12-24T01:24:11.058385Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T21:49:11.824253Z
---

MVP scope (triaged 2026-12-23; this part is what to build). Plan: docs/sprint-956-master-execution-plan.md.

Contract first: bashy/shapeware/remote-work (CONTRACT.md, dag.md), with the rules in the plan and one assertion per case for stories 1, 3 and 4.
- `bashy offer NAME --owner`: any client with the verified owner account may call it. Never combined with another audience.
- `bashy remote call` and `remote add` use the paired host's existing sign-in when no token is set (the resolver other verbs already use). The token is sent only to the paired server, never printed or passed to the command.
- VerifyOutpost and VerifyRelationship establish the user and relation passed to the command. Only the owner relation qualifies for --owner. The originating outpost is unverified. If needed, record “origin not verified”. Ignore caller claims of origin or principal. Check first whether it does today.
- Each call may carry a request id; a repeat returns the first result and does nothing twice.
Tests: verified owner admitted from any client. Refuse members, other accounts, absent or bad signatures and stale timestamps. Supplied origin and principal cannot change authority; existing circle, group and email offers unchanged.

## Original scope (background only)

MVP. In a sandbox an agent on outpost A discovers an offered command registered on the same owner’s outpost B. Use the existing offer and remote call route to run todo add, sprint show --json and sprint board --json. Verify the write on B and compare returned records with B’s local records.

Use the Unix owner class at the existing gate, with metering. No per-offer audience or manually exported account bearer should be necessary for that owner. Check that another owner does not inherit this access. Reuse command portability #4657 and keep the missing-credential diagnostic in #5028. Update covered contracts first and run the agent-identity judge on the gate host.

Review follow-up in yoke 9d1c9fdf. TestRemoteDisconnectAndLimit and
TestRemoteRequestID passed. Identified calls complete independently of
the connection. A timeout leaves an unknown result and a refusal before
execution leaves the ID available.
