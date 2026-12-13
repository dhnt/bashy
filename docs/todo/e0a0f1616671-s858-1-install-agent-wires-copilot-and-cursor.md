---
id: e0a0f1616671
kind: feature
title: S858-1 install-agent wires copilot and cursor
seq: 4275
status: todo
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:09.758165Z
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Cursor/Grok front doors; one word, vendor first
---

Problem: bashy install-agent rejects copilot and cursor; both have only connect-catalog entries. This reverses the Sprint 671 decision that dropped Cursor and demoted Copilot to examples.
Change: in bashy/internal/agentos/installagent.go add both to agentAllSpecs, mcpWriters (reuse jsonMCPWriter), hookWriters, agentInstallers, installAgentOrder and knownAgentsHint. Read each vendor's current docs for config paths and hook formats before writing; do not work from memory.
Acceptance: bashy install-agent copilot --check and bashy install-agent cursor --check pass against a fake CLI with a temp HOME (pattern: installagent_all_test.go); install and uninstall round-trip; TestInstallAgentAllTableMatchesWriters stays green. Tests run on the gate host.
