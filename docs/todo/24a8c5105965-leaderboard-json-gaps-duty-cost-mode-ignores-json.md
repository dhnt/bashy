---
id: 24a8c5105965
kind: bug
title: 'leaderboard: --json gaps (duty cost mode ignores --json, empty duty store prints text, record list omits per-agent event fields)'
seq: 4332
status: todo
priority: p2
created: 2026-12-13T19:17:43.404005Z
---

Found 2026-12-13 by the S856-10 worker while mapping the hidden sprint-page sections to commands. Every other hidden section has a --json command (leaderboard, claim list, steward dashboard --expand agents|todo|sprints|runs|workspaces|salvage|dag|fleet|resources|utilization). Three gaps: bashy leaderboard --duty ... in cost mode ignores --json; an empty duty store returns text under --json; leaderboard record list --json omits fields the page's per-agent event detail showed. Fix so an assistant can answer from data alone.
