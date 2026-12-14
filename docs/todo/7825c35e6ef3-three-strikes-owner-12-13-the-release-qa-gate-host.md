---
id: 7825c35e6ef3
kind: task
title: 'Three-strikes (owner 12-13): the release QA, gate-host dist+receipt and note/tag/draft/workflow/promote sequence were hand-written in session scratch for rc.51, rc.52 and rc.53. Make them reusable bashy dag.md targets: release-qa (fan out over role-named QA hosts from private config: install via the public installer, version, runtime, src fetch, Linux bridge networking with a planted iptables host config), release-dist (gate host: prep pinned sources from go.mod pins, preload, preflight, go mod verify before/after, dist, receipt), release-publish (note, -dev tag, draft prerelease with assets, release.yml run) and release-promote (tier verdict, qa refs, bare tag, promote.yml), each with --dry-run'
seq: 4261
status: done
priority: p0
created: 2026-12-13T10:08:17.315481Z
assignee: codex-gpt6.2-astra
sprint: 850
sprint_id: b3097b4a-b0a6-59e5-ba79-c963a92a0639
sprint_title: 'The Independence Day: dhnt/bashy as a closed system that builds itself and creates and shapes apps with no external tool, package, module or source'
closed: 2026-12-14T20:58:13.699754Z
closed_by: claude-fable5.2
---
