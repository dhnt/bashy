---
id: 3a1e3116a810
kind: bug
title: 'S906.1 The telemetry query backend answers 502 and cost shows no token use after a day of agent runs: root cause, fix'
seq: 4653
status: done
priority: p0
labels:
    - otel
reporter: claude-fable5.2
created: 2026-12-16T06:28:52.822Z
assignee: muse-conductor
sprint: 906
sprint_id: 0e989360-6ff3-5b06-bcc2-017bbbdedc4c
sprint_title: 'Telemetry carries the steward''s numbers: the query backend answers, tokens and sprint events are recorded'
closed: 2026-12-16T09:06:18.068763Z
closed_by: claude-fable5.2
---

Seen 2026-12-16 on the dev box with the OTel stack running (query proxy answers 200): 'bashy otel failed' returns 'backend returned 502 Bad Gateway'; 'bashy otel cost' returns '0 matches' although five vendors' agents ran all day; every sprint card shows 'tokens: missing' and 'diff lines: production missing'. Root cause first, recorded here (product defect, test defect or environment), then the fix where the cause lives. Where to look: yoke/pkg/otelquery (summary.go Cost, the proxy), yoke/pkg/telemetry, yoke/pkg/usageledger, yoke/pkg/llmbudget, yoke/pkg/cligw/worker.go and yoke/pkg/weave/streamjson.go (where a run's usage is read), yoke/pkg/weave/weave_story_report.go (the card lines). Token use is recorded under the current OTel generative-AI attribute names; check the published convention, do not invent names. An error from a store names the store, the cause and the command that fixes it.

## Root cause (recorded 2026-12-16 by muse-conductor on the dev box, read-only)

Reproduced both symptoms: `bashy otel failed` -> `backend returned 502 Bad Gateway`; `bashy otel cost` -> `0 matches`. Two compounding causes, one environment, one product:

1. 502 is environment (one backend process down), plus a product gap in how we report it. The proxy on :31415 answers 200 on `/`, `/metrics/`, `/logs/`, but `/traces/` returns 502 with an empty body. No trace-store listener exists (only the log store :64900 and metrics store :64902 listen; the OTLP ingress ports are dark too) while the trace store data dir sits stale. Product gap where it lives: `yoke/pkg/otelquery` cannot tell "store says nothing" from "store unreachable" on the trace path -- `Reachable()` in `store.go` probes only the metrics backend, so the stack looks healthy while traces are down, and `client.get` surfaces a bare `502 Bad Gateway` naming no store, cause, or fix. Fix: per-backend reachability plus a 502 error naming the OTel trace store, the likely cause (backend process down), the restart command (`bashy otel serve`) and a health check. No silent restart.
2. `cost` 0 matches is a product defect, twice over. `Cost` in `yoke/pkg/otelquery/summary.go` reads metrics `ycode.llm.cost.dollars` / `ycode.llm.tokens.total`, but nothing any agent run executes ever emits those metrics: the metrics store is completely empty. Agent runs record token use only as trace span attributes (`gen_ai.usage.*` via `yoke/pkg/telemetry/genai.go`, called only from the `chat` package paths) and as `usage.jsonl` lines (cligw `onUsage`). The busiest path -- the cligw worker serving the vendors' agents all day -- parses usage in `worker.go usageFromEvent` and never records it to telemetry. So after a day of agent runs there is genuinely nothing under the names `cost` reads. Fix where it lives: record gen-AI usage spans on the cligw worker path under the published convention names (verified against the published spec: `gen_ai.request.model`, `gen_ai.response.model`, `gen_ai.usage.input_tokens`, `gen_ai.usage.output_tokens`; semconv still Development status, schema pinned as `GenAISemConvVersion` in `genai.go`), and make `Cost` aggregate from the trace store spans instead of the never-emitted metrics. No new store.
