---
id: da6f75b53863
kind: feature
title: 'Steward UI dashboard: car layout, mini sprint view, vendors and sessions above the Steward chat'
seq: 4446
status: done
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:15.455587Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:36:11.900626Z
closed_by: claude-fable5.2
---

Order: fourth. Repos: yoke (`pkg/webconsole/artifact`: `dash.html`, `dash.js`, `stats.js`, `agents.js`; route `GET /dash/`), bashy (`examples/tray/main.go`).

This page is the person's interface for everyday software shaping across several vendor CLI/TUI sessions and vendor assistants. No external scripts or fonts; inline SVG gauges; colors from the shared kit palette; light and dark.
- `<bashy-stats>` (reusable): gauges from the board's resources, utilization and quota panels over the existing `/api/sprint/stream`. Embedded in `/dash/`, `/sprint/` and today's web page.
- `<bashy-agents>` (reusable): the sessions list; a row opens a console drawer (the vendored xterm from `pkg/webterm`) with a steer box, Interrupt, and Pause/Resume/Kill for weave runs. Also embedded in `/sprint/`.
- Layout as a car. Ignition and gear: steward Start/Stop, seat holder, backing agent and band, the `shape auto` switch. Gauges: speed = agent utilization with its verdict; revs = CPU and load; temperature = memory and pressure; fuel = lowest quota headroom per vendor account with its reset time; disk. Warning lights: needs-you, failed commands (`otel failed`), resource alarms, blocked or stale runs, throttled accounts, a failed steward duty; each links to its list and shows the fixing command. Passengers: `<bashy-agents>`. Trip: items closed today and model cost (`otel cost`).
- Each control shows its command: `bashy steward start|stop|release`, `bashy shape auto on|off`, `bashy chat steer|interrupt|attach ID`, `bashy weave pause|resume|kill`, `bashy approve allow|deny ID`, `bashy steward dashboard --json --expand ...`.
- Tray: one new item, Dashboard, opening `/dash/` in a tray window. The tray still starts and stops nothing itself.

Acceptance: webconsole asset and contract tests pass; with two sessions of different vendors running, attach to each, steer one, pause and resume a weave run. Browser-driven checks run on the gate host, not the dev box.

Added by the supervisor 2026-12-14 (owner: the page must show the way work runs now):
- Route: the `work` panel as a list between the gauges and the passengers: each sprint or todo in flight with its manager, reviewer, stage and who it waits on. View only; a change is asked for in the chat.
- Passengers show each session's role (supervisor, manager, reviewer, worker).
- Two more warning lights: waiting for review (a submitted story with no review yet, with its age) and waiting for you (the existing needs-you).
- Commands shown with the route: `bashy sprint handoff N --to SEAT --reviewer SEAT`, `bashy sprint wait N --for handback`, `bashy sprint accept N STORY`.
Acceptance adds: with one sprint handed off and one story submitted, the route shows both stages and the waiting-for-review light is on.

Added 2026-12-14 from the owner's description of how he works today (the sprint board to add and close stories, resource stats, bashy agents for utilization, a browser tab per vendor for spend and quota):
- `<bashy-sprint>` (reusable, the mini sprint view): the route is this part. Sprint rows from the `work` panel ordered by who they wait on (owner, supervisor, reviewer, manager, nobody), then by age; a row opens to its stories with their state, as `bashy sprint board` shows them. View only: adding and closing a story is asked for in the chat box under it. Embedded in `/dash/`.
- Vendors: one table from the `quota` panel, a row per configured account whatever its state: vendor, plan, window, used percent, headroom, reset time, and status. An account bashy cannot measure says so (unmeasured or unavailable) with the command that explains why; it is never left out. The fuel gauge reads the same rows.
- Disk and memory: the resources gauges show free disk and memory in absolute figures as well as percent, and the resource alarm light names what is low.
Acceptance adds: the vendors table lists every configured account, including unmeasured ones; a sprint row opens to its stories.

OWNER DECISION 2026-12-14, overrides the text above where they differ: the dashboard is part of the Steward UI. There is no separate /dash/ page and no new tray item. The window the tray Steward item opens (the meet Steward app, yoke pkg/meet/web/src/StewardApp.tsx) is the dashboard: the car layout (ignition and gear, gauges, warning lights), the mini sprint view, the vendors table and the sessions list sit above the existing Steward chat, which stays at the bottom. The reusable parts (stats, sprint, agents) stay reusable and are also embedded in /sprint/ as written. If work on /dash/ has started, move its content into the Steward app and drop the route. Acceptance as above, read against the Steward window; the browser check on the gate host opens the Steward app.
