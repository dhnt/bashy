---
id: 57105d476017
kind: feature
title: S858-3 fleet tool definitions for Copilot and Grok workers with common words
seq: 4277
status: done
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:10.72901Z
assignee: codex-fe457f28
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Grok Build front doors; one word, vendor first
closed: 2026-12-14T12:19:18.385454Z
closed_by: codex-fe457f28
---

Problem: copilot.yaml is an unverified example and grok is an unverified example, so neither can be launched or steered as a weave or sprint worker in a mixed-vendor team.
Change: promote bashy/examples/fleet/tools/copilot.yaml and add grok.yaml under yoke/pkg/fleet/baseline/tools/ with launch, steer, decoder, integration and usage_signals blocks (claude.yaml is the reference). Their commands blocks map the common words (plan, search, review, delegate to the vendor's cloud agent) to each vendor's own feature: the word goes to the vendor's feature when it exists and is enabled, to another reachable vendor's feature next, and to the bashy built-in last.
Acceptance: bashy weave fleet --probe lists both; decoder tests against recorded output fixtures; one weave run with a fake copilot and a fake grok worker completes and merges. Use pinned, checksum-verified official binaries through existing managed launch.
