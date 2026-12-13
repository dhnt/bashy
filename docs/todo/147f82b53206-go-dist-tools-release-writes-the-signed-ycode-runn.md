---
id: 147f82b53206
kind: task
title: 'Go dist (tools/release) writes the signed ycode runner into the SHARED Go module cache: on the gate host, the cached yoke module (external/ollama/runner_embed) gained ycode-runner.gz + ycode-runner.sigstore.json during a sealed dist on 12-13 02:35 UTC (dir made writable 12-12 15:59 UTC); the next dist''s preflight then fails ''go mod verify: dir has been modified'' (checked from outpost). Repaired the venue by removing the two files (all modules verified). Root-cause the write path (dist.go private module overlay / mutable copy vs fetch-signed-runner.sh YOKE_DIR) and fix: the shared cache is never written'
seq: 4244
status: done
priority: p0
created: 2026-12-13T08:52:26.310032Z
assignee: codex-gpt6.2-sol
sprint: 850
sprint_id: b3097b4a-b0a6-59e5-ba79-c963a92a0639
sprint_title: 'The Independence Day: dhnt/bashy as a closed system that builds itself and creates and shapes apps with no external tool, package, module or source'
closed: 2026-12-13T09:27:11.532256Z
closed_by: claude-opus5.5-s838
---
