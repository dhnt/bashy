---
id: 2c0c0c118a39
kind: test
title: bashy internal/agentos suite is not hermetic inside a live agent session (64 failures)
seq: 4953
status: todo
priority: p1
labels:
    - bashy
created: 2026-12-21T09:57:11.356252Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Dev box, inside a Claude Code session with BASHY_AGENT and BASHY_SESSION_CLAIM set: GOWORK=off go test ./internal/agentos fails 64 tests, the same 64 on clean bashy f2e1c951 and with the 8a10e79f change (comparison by test name). Sample: TestAgentIdentityGateRefusesDetachedVendorSession says 'vendor session id accepted without a harness ancestor': the test sees the real harness ancestor and agent env. Other groups: inbox/unread-hint, confirm/approval, autopilot, sprint drive, genie notices, catalogue tests (TestAllListedCommandsAreSupported, TestVerbSynopsisCoversEveryVerb). Classify each group by name (venue vs product vs test); for venue, make the tests clear the agent-session env and ancestry they depend on, so the suite gives the same verdict from an agent session as from a plain shell. Agents run this suite, so this is the normal venue. Includes the agent-identity judge per the sprint rules, since the identity gate is front-door.
