---
id: d7515b04c9ba
kind: feature
title: S904.1 Teach agents to build and reuse security scanners on demand
seq: 4648
status: todo
priority: p1
created: 2026-12-16T05:34:53.466396Z
sprint: 904
sprint_id: 4c8cdffa-6368-5979-8640-9654512916f1
sprint_title: Bashy security tools on demand
---

## User story

As a user I can ask an agent to inspect a downloaded model, executable, package or other artifact. The agent finds or assembles a trustworthy scanner and leaves a verified extension another agent can reuse.

## Approach

Rod, not fish. Bashy is all you need. Deliver one reusable Bash# skill-script that teaches agents to discover existing capabilities first and assemble missing security tools on demand. Preserve the pure-Go distribution. Use existing command registration, skill discovery, structural verification and execution verification. Use Go only for genuinely missing primitives and wrap third-party packages in Bash# fenced blocks.

Select permissively licensed upstream tools. Review dependencies and their licenses, verify provenance, pin versions and check digests against trusted records before installation or execution, including before skill learn. Structural verification alone does not establish trust. Keep verified extensions locally discoverable.

Use static GGUF inspection for embedded payloads and poisoned chat templates as the worked example. Reference options are GGUF Radar (MIT, https://github.com/Root0ne/gguf-radar), ModelAudit (MIT, https://github.com/promptfoo/modelaudit) and YARA-X (BSD-3-Clause, https://github.com/VirusTotal/yara-x). No mandatory scanner dependency, bundled antivirus engine, proprietary signature database, new command family or general runtime security subsystem.

## Acceptance

- From a natural-language GGUF inspection request, an agent follows the skill to assemble a scanner without modifying or rebuilding Bashy.
- Reject unverified or tampered dependencies before execution. Never execute the target artifact or render its embedded template.
- Report findings, coverage limits and actionable remediation in human-readable and JSON output. Return meaningful exit codes. Failures include a runnable recovery step.
- Distinguish benign, suspicious, malformed and unsupported synthetic fixtures. Missing capabilities, failed or partial scans cannot report clean. A negative result describes only the checks performed.
- A second agent discovers and reuses the verified local extension.
- Using the same instructions, an agent assembles a different scanner without changing the skill or Bashy.
- Demonstrate all criteria unattended in an isolated test with harmless fixtures, no live malware and no human or real account required.
