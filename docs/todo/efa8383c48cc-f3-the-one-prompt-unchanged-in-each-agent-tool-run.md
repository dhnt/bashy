---
id: efa8383c48cc
kind: test
title: 'F3 The one prompt, unchanged, in each agent tool: run it contained, or with the owner''s recorded risk acceptance'
seq: 4751
status: done
priority: p1
labels:
    - examples
created: 2026-12-17T16:28:03.943807Z
assignee: claude-opus5.5
sprint: 921
sprint_id: c8fd26b5-f343-5ad2-87cc-34947dd75219
sprint_title: 'On-call elf follow-up: track the DEV submission and fix the known issues left by Sprint 918'
resources:
    - gate-host
closed: 2026-12-18T13:28:02.304319Z
closed_by: claude-opus5.5
---

Sprint 918 E7 closed on the script; no tool passed the prompt. Rows on the gate host: codex not signed in; claude, agy and opencode refused by bashy's unattended-launch guard (needs a contained run or BASHY_ALLOW_UNSAFE_AGENT_LAUNCH=1, which the owner declined on the shared host during the cert run); OpenClaw has no host install. Options for the owner: run after the cert run with the risk accepted for one lane, or on a throwaway Linux host. One tool at a time; record pass or the exact failing step per tool. Related idea, not started: a generic agent runtime option (host, oci, openshell).
