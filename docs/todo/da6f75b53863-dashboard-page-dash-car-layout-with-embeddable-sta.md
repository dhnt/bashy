---
id: da6f75b53863
kind: feature
title: 'Dashboard page /dash/: car layout with embeddable stats and agents parts'
seq: 4446
status: todo
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:15.455587Z
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
---

Order: fourth. Repos: yoke (`pkg/webconsole/artifact`: `dash.html`, `dash.js`, `stats.js`, `agents.js`; route `GET /dash/`), bashy (`examples/tray/main.go`).

This page is the person's interface for everyday software shaping across several vendor CLI/TUI sessions and vendor assistants. No external scripts or fonts; inline SVG gauges; colors from the shared kit palette; light and dark.
- `<bashy-stats>` (reusable): gauges from the board's resources, utilization and quota panels over the existing `/api/sprint/stream`. Embedded in `/dash/`, `/sprint/` and today's web page.
- `<bashy-agents>` (reusable): the sessions list; a row opens a console drawer (the vendored xterm from `pkg/webterm`) with a steer box, Interrupt, and Pause/Resume/Kill for weave runs. Also embedded in `/sprint/`.
- Layout as a car. Ignition and gear: steward Start/Stop, seat holder, backing agent and band, the `shape auto` switch. Gauges: speed = agent utilization with its verdict; revs = CPU and load; temperature = memory and pressure; fuel = lowest quota headroom per vendor account with its reset time; disk. Warning lights: needs-you, failed commands (`otel failed`), resource alarms, blocked or stale runs, throttled accounts, a failed steward duty; each links to its list and shows the fixing command. Passengers: `<bashy-agents>`. Trip: items closed today and model cost (`otel cost`).
- Each control shows its command: `bashy steward start|stop|release`, `bashy shape auto on|off`, `bashy chat steer|interrupt|attach ID`, `bashy weave pause|resume|kill`, `bashy approve allow|deny ID`, `bashy steward dashboard --json --expand ...`.
- Tray: one new item, Dashboard, opening `/dash/` in a tray window. The tray still starts and stops nothing itself.

Acceptance: webconsole asset and contract tests pass; with two sessions of different vendors running, attach to each, steer one, pause and resume a weave run. Browser-driven checks run on the gate host, not the dev box.
