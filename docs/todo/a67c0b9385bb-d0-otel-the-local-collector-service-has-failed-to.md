---
id: a67c0b9385bb
kind: bug
title: 'D0: otel - the local collector service has failed to start since about 2026-11-22 (bashy otel serve exits ''go: go.mod file not found'')'
seq: 3366
status: todo
priority: p1
labels:
    - otel
    - bashy
created: 2026-11-30T17:02:14.541697Z
---

Observed 2026-11-30 on the dev box: the supervised service runs bashy otel serve and exits 1 with 'go: go.mod file not found in current directory or any parent directory'; bashy otel --help fails the same way from every directory tried. The collector store holds partitions for 2026-11-21..22 only, so traces since then exist only in the local span spool, which keeps about 5 hours. Impact: the planned self-learning loop treats OTel as the primary training source; none is being kept. Likely the same family as bbbb3b54a44e (first-use adapter and source checkout not refreshed when the binary changes) and cbce9995d70e (embedded adapter extracted without its Go source), not yet proved. Root cause before any fix (CLAUDE.md): name the failing step, check the venue, bisect against the binary update around 11-22, record the cause here.

Taken off Sprint 762 on 2026-11-30 (owner: descope to an MVP). Not cancelled: it stays an open item with no sprint, and nothing in it changed. The sprint does not wait for it: D2 keeps its records in a local file. It remains a p1 bug on its own, since no traces are being kept.

Re-observed 2026-12-13 on the dev box: 'bashy otel failed --since 168h' returns 0 matches during a week with known failing commands (for example a command-not-found and a refused flag, both exit 2), so failed spans are still not kept. Linked to Sprint 851 as story 0b of docs/sprint-851-master-execution-plan.md: the OTel sweep (239197ab) needs kept traces. Root cause before any fix, as above.

ROOT CAUSE (Sprint 851 story 0b, 2026-12-13, dev box). Classification: product defect.
1. Facts. The stack is up: `bashy otel serve` on the proxy port; victoria-traces has partitions through today, holding outpost spans. The bashy span spool (~/.agents/otel/spool/spans.jsonl, the default file sink, 34 MB) holds 6137 failed exec spans in its last 50k lines. The trace store holds zero `exec*` spans, so `bashy otel failed` reports 0 matches.
2. Path. bashy processes have no OTLP endpoint in their environment, so spans go only to the spool (telemetry.isFileExporter, by design). The only spool→store path is importSpool at `otel serve` start (yoke external/otel/otelcli/importer.go), which POSTs to `<proxy>/insert/jsonline`.
3. Failure. That route returns 404: a probe POST to it on the running proxy → 404. The route is in today's source (external/otel/stack/service.go), but the process actually serving is the provisioned binary at <bashy cache>/bin/otel, dated 2026-07-22, which does not contain the route (string absent from the binary). Every serve-start import fails ("spooled spans not imported (left in place)"), and the spool compacts at its 64 MiB bound, so bashy spans are never kept in a store.
4. Why stale. bashy/optional/otel resolveOtelBinary takes binmgr.CachedBinary("otel"), and binmgr.ProvisionManaged's flat layout treats any existing file as a permanent cache hit (managed.go "1. cache hit"). The adapter is rebuilt with each bashy update; the stack binary it execs is never refreshed.
5. Second gap found on the way. Even when imported, /insert/jsonline lands in the LOGS store, while `otel failed` queries the TRACES store; imported spool spans would still be invisible to `failed`.

Decision (agent, technical, reversible): Sprint 851's learn loop reads the local spool directly through telemetry.ReadHistory/SummarizeHistory (failures and run.anomaly are already projected there), so the loop does not depend on the collector. The fix for this item is follow-up work outside the 851 MVP: refresh the managed otel binary when it is older than the bashy build (or version-pin it), and make `otel failed` read spool-imported records. A blanket refresh policy for every ProvisionManaged tool (podman, ollama) is broader and needs its own plan.
