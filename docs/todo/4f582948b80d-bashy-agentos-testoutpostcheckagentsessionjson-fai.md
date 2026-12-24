---
id: 4f582948b80d
kind: test
title: 'bashy agentos: TestOutpostCheckAgentSessionJSON fails (pre-existing, seen during Sprint 926 S4)'
seq: 4803
status: todo
priority: p3
created: 2026-12-18T18:35:33.13257Z
---

Triage 2026-12-23: the full run on the gate host on 2026-12-23 had one failure and it was another test. Confirm this one ran and was not skipped, then close.

## Original text

Seen failing in bashy internal/agentos during Sprint 926 S4 (worker run #25); not caused by 926. Root cause not yet investigated: run the test alone (unit, time-boxed in minutes), identify the failure by name against the last green evidence, then fix where the cause lives.

## Cause (2026-12-24, claude-fc54dc6e)

Test defect: the test expects behaviour that was removed on purpose.

- The test (last changed by bashy cb9c2bb3, 2026-12-13) sets CLAUDECODE and CLAUDE_CODE_SESSION_ID and wants the notice "this claude session is claude-8e84f3ea" on stderr, once.
- yoke 30dec6f2 (2026-12-16) changed `bus.StampAdHocIdentity`: a speaker comes from a launch record or an attended terminal, "without minting a session identity", and the guidance says that environment variables cannot establish a speaker. So the notice is never printed.
- Measured at bashy 4eae6fdb with an empty environment plus those two variables: no notice from `outpost check --json`, `mb list`, `inbox` or `todo list`. Removing any one of the other inherited agent variables changes nothing, so it is not this computer. Also red on bc6c4c4b.

The JSON on stdout is complete, which is the part worth keeping. Suggested: assert that, and drop the notice. Whether the notice should come back is a question for the identity contract, not for this test.
