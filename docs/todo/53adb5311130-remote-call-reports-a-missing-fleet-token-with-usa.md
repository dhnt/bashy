---
id: 53adb5311130
kind: bug
title: Remote call reports a missing fleet token with usage but no recovery command
seq: 5028
status: done
priority: p2
created: 2026-12-22T10:26:34.153291Z
assignee: codex-gpt6.3-astra
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Agents work together across vendors, owners and outposts: sprint and work sessions as a service'
depends:
    - b409deb98456
points: 1
closed: 2026-12-24T01:24:14.592777Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T21:49:56.051506Z
---

MVP scope (triaged 2026-12-23; this part is what to build). Plan: docs/sprint-956-master-execution-plan.md.

Two errors name the cause and the next command: this host is not signed in, and the other outpost has no such offer. Neither asks anyone to paste a token. One unattended test each.

## Original scope (background only)

Reported during the first Sprint 955 walk attempt from a second outpost under the same owner. With BASHY_FLEET_TOKEN absent, run `bashy remote call HOST todo --definition` where HOST is the serving outpost. The caller sees “remote call needs BASHY_FLEET_TOKEN” and usage, with no explanation of the credential requirement or next command. The serving outpost had no todo or sprint offer and the caller had no mounts. Those are separate observations. The attempt stopped before offer resolution could be verified.

Follow the rule that every error says how to fix it. Explain what the caller needs and why, then give a concrete, valid next command for the current setup. Avoid exposing secrets or asking the person to paste an account bearer. Cover this failure in an unattended sandbox regression test. Related walk #5025 (49bf9b2037c1).

Focused reproduction on the sprint branch before the fix (Go 1.27.5).
TestRemoteSignInFix and TestRemoteMissingFix failed for both call and add.
The endpoint resolver returned configuration requirements and both HTTP
paths returned a raw 404. Product diagnostics lacked recovery commands.
