---
id: 0c437385a90a
kind: feature
title: Show how much of the GLM plan is left
seq: 1798146249
status: todo
priority: p2
labels:
    - fleet
created: 2026-12-29T11:24:26.505388Z
---

bashy reports the Z.ai coding plan as unmeasured; on 2026-12-29 its weekly limit was used up and every GLM agent looked hung. Prior art: Orca (stablyai/orca, MIT) reads the plan's quota from the vendor's monitor endpoint /api/monitor/usage/quota/limit with the same key (src/main/rate-limits/providers/zcode, src/main/zcode). Wanted: a usage probe on the plan record, as for Kimi and DeepSeek, after checking that the endpoint is allowed for this use.
