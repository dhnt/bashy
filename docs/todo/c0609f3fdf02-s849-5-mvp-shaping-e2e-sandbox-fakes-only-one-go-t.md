---
id: c0609f3fdf02
kind: task
title: 'S849.5 MVP shaping e2e (sandbox, fakes only): one go-test suite proves a bashy user shapes from every MVP front end and the loop intake feeds it. Legs: (a) the command/MCP sequence a codex CLI and a claude CLI session issue through the local bashy MCP/CLI (shape wish, preview, verify, approve, undo) on today and on bashy''s own src tree src/github.com/qiangli/yoke (needs 67c658ff); (b) fake Duet and Dots gateway clients doing the same on today and the src tree (extend internal/agentos/e2e_fleet_mvp_test.go, no new harness); (c) intake: feedback request twice -> one item with count 2 and a triage card; shape-feed --source file: -> todo -> wish; a watch intake rule (3dc39254) over a fixture files N once, rerun files none. Agents replayed (genie or stub) - vendor agents are never faked into models; no live human, no real account. Runs headless in bashy oci or go test; one command; ROW-level PASS per leg.'
seq: 4288
status: done
priority: p1
created: 2026-12-13T13:19:08.214647Z
assignee: codex-gpt6.2-astra
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T13:55:55.584912Z
closed_by: claude-opus5.5-s849
---
