---
id: 5d9a6760ce53
kind: feature
title: 'auto learn: a managed agent tool upgrades itself'
seq: 4381
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T13:30:57.890872Z
assignee: codex-gpt5.6-sol
sprint: 865
sprint_id: fe415028-0903-5fe4-85cf-9460aac4d368
sprint_title: Agents fix agent-tool failures; managed tools upgrade themselves
closed: 2026-12-14T14:50:22.207182Z
closed_by: codex-gpt6.2-sol
---

Owner note (2026-12-14): this is the feature. bashy learns that a newer vendor release exists and that the pinned one has fallen behind (a vendor default model the pin rejects, as with codex 0.171.0 vs gpt-6.3-astra and claude 2.1.295 vs claude-fable-5-2), and upgrades the managed tool itself: fetch the vendor's published checksums for the new version, write the host-local overlay (cli.managed.version + platform sha256), run the live verify, keep the old version to fall back to if verify fails, and file a feedback record so the baseline pin moves for everyone.

Part of the self-improvement loops (heal, learn, improve as bashy commands). Never follows a version without a verified checksum and never uses the PATH copy. Whether an upgrade runs unattended is the owner's standing policy; without one it asks once through the approval chain.

Related bug: 70031ecf (on an error, ask the agent itself to diagnose and fix).

Design (owner 2026-12-14, supersedes the sketch above where they differ): docs/sprint-865-master-execution-plan.md. No per-failure detector and no matching of error text; a session that ends badly is handed to an agent.
