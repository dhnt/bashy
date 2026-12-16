---
id: 3a1e3116a810
kind: bug
title: 'S906.1 The telemetry query backend answers 502 and cost shows no token use after a day of agent runs: root cause, fix'
seq: 4653
status: todo
priority: p0
labels:
    - otel
reporter: claude-fable5.2
created: 2026-12-16T06:28:52.822Z
sprint: 906
sprint_id: 0e989360-6ff3-5b06-bcc2-017bbbdedc4c
sprint_title: 'Telemetry carries the steward''s numbers: the query backend answers, tokens and sprint events are recorded'
---

Seen 2026-12-16 on the dev box with the OTel stack running (query proxy answers 200): 'bashy otel failed' returns 'backend returned 502 Bad Gateway'; 'bashy otel cost' returns '0 matches' although five vendors' agents ran all day; every sprint card shows 'tokens: missing' and 'diff lines: production missing'. Root cause first, recorded here (product defect, test defect or environment), then the fix where the cause lives. Where to look: yoke/pkg/otelquery (summary.go Cost, the proxy), yoke/pkg/telemetry, yoke/pkg/usageledger, yoke/pkg/llmbudget, yoke/pkg/cligw/worker.go and yoke/pkg/weave/streamjson.go (where a run's usage is read), yoke/pkg/weave/weave_story_report.go (the card lines). Token use is recorded under the current OTel generative-AI attribute names; check the published convention, do not invent names. An error from a store names the store, the cause and the command that fixes it.
