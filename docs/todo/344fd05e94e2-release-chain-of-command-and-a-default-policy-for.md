---
id: 344fd05e94e2
kind: feature
title: release chain of command and a default policy for app upgrades
seq: 4382
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T13:40:05.144308Z
assignee: claude-fable5.2
sprint: 865
sprint_id: fe415028-0903-5fe4-85cf-9460aac4d368
sprint_title: Agents fix agent-tool failures; managed tools upgrade themselves
closed: 2026-12-14T14:50:26.089234Z
closed_by: codex-gpt6.2-sol
---

Owner decision (2026-12-14): yes to the chain of command and a default policy for all app upgrades; a designated chain for build/release/install. Design in docs/sprint-865-master-execution-plan.md (S3).

All data, no engine code: (1) a release seat as a team template (reports to the steward, host scope, decides the kinds upgrade, install and build); (2) a workflow starter build-release-install beside auto-issue-resolution; (3) a default owner rule shipped with bashy: a request of kind upgrade whose new version has a verified vendor checksum is approved by the release seat without asking the person. The owner changes it in the host rules file (allow: owner turns asking back on). Non-delegable risk tags (deploy, security, credentials, money, delete, access) still reach the person.

Acceptance: with the defaults, an upgrade need of a managed tool is approved by the chain and the person is told what changed and how to undo; with allow: owner it escalates; a need carrying a non-delegable tag escalates under both. Tests use a fake person and fake seats; none waits for a human.
