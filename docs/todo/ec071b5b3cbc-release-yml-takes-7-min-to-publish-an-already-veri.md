---
id: ec071b5b3cbc
kind: task
title: 'release.yml takes ~7 min to publish an already-verified release; real work is <1 min. rc.53 run 49094409650: verify receipt+draft bytes 47s, attest 2s, signing-status checks 0-2s; the rest is moving the 3.5 GB asset set: upload-artifact 1m31s, then download-artifact in each of three jobs (macos-15 4m03s, provenance 1m46s, windows-2025 55s). Owner 12-13: not acceptable for tagging a release whose tests are all green. Fix: one job, no artifact upload/download: verify, check declared signing status from the notes, attest by digest (checksums, no bytes); hosted macOS/Windows runners only when a platform is declared signed. Target: publish in about a minute with the same checks'
seq: 4260
status: done
priority: p1
created: 2026-12-13T09:52:44.180778Z
assignee: codex-gpt6.2-sol
sprint: 850
sprint_id: b3097b4a-b0a6-59e5-ba79-c963a92a0639
sprint_title: 'The Independence Day: dhnt/bashy as a closed system that builds itself and creates and shapes apps with no external tool, package, module or source'
closed: 2026-12-14T20:58:03.994904Z
closed_by: claude-fable5.2
---
