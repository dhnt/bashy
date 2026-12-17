---
id: 97699b6aff3b
kind: feature
title: 'P1 Tool results through the vendor assistant door are summaries by default: the result line first, detail only on request'
seq: 4760
status: todo
priority: p1
labels:
    - assistant
created: 2026-12-17T16:51:03.422932Z
sprint: 922
sprint_id: a94c5e84-642e-5d4a-8dc5-9a95c51f4f41
sprint_title: 'Vendor assistant performance tuning: response time and tokens through the assistant door'
---

Owner 12-17, while watching the Sprint 916 verification in Dots. Why: every tool result bashy returns becomes part of the assistant's conversation and is read again on each later turn, so a long result costs tokens on every turn after it. Devices do not multiply the cost (browser, phone and desktop are views of one conversation); history length does. bashy cannot compact a conversation the vendor holds; it controls the size of what it returns. First case, seen in Dots: 'bashy sprint review N STORY --dry-run' returned about fifteen 'excluded=AGENT reason=cached probe: unusable tool' lines to say which reviewer it picked, and it appeared twice in one thread. Second case: a needs-approval answer came back as raw JSON with empty text, so the person had nothing readable. Existing: a per-call output cap (default 40960 bytes, reader profile budget_bytes), which is a ceiling and not a target. Prior art to record before building: how MCP servers bound tool output (result limits, pagination, resource links) and each vendor's context handling. Measure: bytes returned per call through the door, before and after, on the same requests (bashy otel). Baseline 12-17: about 40 s median, 66 s p90 per Dots request end to end, which the owner finds acceptable; speed is not the issue, size is.
