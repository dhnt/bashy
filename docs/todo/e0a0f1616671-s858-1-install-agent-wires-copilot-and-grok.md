---
id: e0a0f1616671
kind: feature
title: S858-1 install-agent wires copilot and grok
seq: 4275
status: done
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:09.758165Z
assignee: codex-fe457f28
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Grok Build front doors; one word, vendor first
closed: 2026-12-14T12:19:49.852823Z
closed_by: codex-fe457f28
---

Problem: install-agent lacks Copilot CLI and Grok Build support.
Change: in bashy/internal/agentos/installagent.go add both to agentAllSpecs, mcpWriters (reuse jsonMCPWriter), hookWriters, agentInstallers, installAgentOrder and knownAgentsHint. Read each vendor's current docs for config paths and hook formats before writing; do not work from memory.
Acceptance: bashy install-agent copilot --check and bashy install-agent grok --check pass against a fake CLI with a temp HOME (pattern: installagent_all_test.go); install and uninstall round-trip; TestInstallAgentAllTableMatchesWriters stays green. Tests run on the gate host.
