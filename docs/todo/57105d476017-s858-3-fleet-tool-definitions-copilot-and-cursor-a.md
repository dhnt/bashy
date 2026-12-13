---
id: 57105d476017
kind: feature
title: 'S858-3 fleet tool definitions: copilot and cursor as weave workers, with the common words mapped'
seq: 4277
status: todo
priority: p1
labels:
    - vendor-assistant
created: 2026-12-13T12:28:10.72901Z
sprint: 858
sprint_id: 162a9582-14d0-59e9-a162-532f25fe9cbc
sprint_title: Copilot and Cursor/Grok front doors; one word, vendor first
---

Problem: copilot.yaml is an unverified example and cursor has no tool file, so neither can be launched or steered as a weave or sprint worker in a mixed-vendor team.
Change: promote bashy/examples/fleet/tools/copilot.yaml and add cursor.yaml under yoke/pkg/fleet/baseline/tools/ with launch, steer, decoder, integration and usage_signals blocks (claude.yaml is the reference). Their commands blocks map the common words (plan, search, review, delegate to the vendor's cloud agent) to each vendor's own feature: the word goes to the vendor's feature when it exists and is enabled, to another reachable vendor's feature next, and to the bashy built-in last. grok.yaml stays an example unless Grok ships its own CLI agent; inside Cursor, Grok is a model choice.
Acceptance: bashy weave fleet --probe lists both; decoder tests against recorded output fixtures; one weave run with a fake copilot and a fake cursor worker completes and merges.
