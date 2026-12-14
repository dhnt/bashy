---
id: a0334b2dad36
kind: feature
title: 'Dashboard web endpoints: session console, steer and steward controls on the apps console'
seq: 4445
status: done
priority: p2
labels:
    - steward
    - dashboard
created: 2026-12-14T22:07:14.898028Z
assignee: codex-50458491
sprint: 874
sprint_id: 5e04f531-d193-5070-a66c-7f3c666b57a5
sprint_title: Steward restart after stop and the driver's dashboard
closed: 2026-12-14T23:36:08.176997Z
closed_by: claude-fable5.2
---

Order: third. Repo: yoke (`pkg/webconsole`, `pkg/meet`).

Same owner-only guard as the existing `POST /api/sprint/needs/{id}`.
- `GET /api/sessions/{id}/console` (websocket): the meet console stream (`pkg/meet/console.go`) generalized from an agent seat to any room card with a capture file. Move the streaming loop into a shared function taking a `room.Card`; meet keeps its route on top of it.
- `POST /api/sessions/{id}/steer` and `/interrupt`: the same functions as `chat steer` / `chat interrupt`, keeping the refusal while a trust or approval prompt is on screen.
- `POST /api/sessions/{id}/pause|resume|kill` for weave runs.
- `POST /api/steward/start|stop` and `POST /api/shape/auto`: reuse meet's steward host (`pkg/meet/steward_control.go`) through the `/meet` mount if it is same-origin; no second implementation.

Acceptance: handler tests with a fake room card and capture file: stream, steer, refused steer on a prompt, owner-only.

TestDashboardSessionConsoleAndControls red in initial run. A different loopback origin upgraded with HTTP 101. Meet permits loopback origins on other ports and the standard cross-origin protection skips GET. Require matching origin for the dashboard websocket in addition to the board owner check.

Positive detached resume test needs the existing toolchain in its private HOME fixture. A cold download of the toolchain exceeded wrapper registration time. Preserve installed Go cache paths and prohibit downloads for this test. Owner, stream, prompt refusal and scoped control checks passed.

Supervisor return reproduced before correction on 703d5f3e. TestDashboardRefusesRelayOwner fails on nine routes. A signed relay owner passes boardAnswerer because approvals deliberately allow that relationship. Console, steer and interrupt reached room lookup (404), weave actions reached control (409), steward actions reached dispatch (503), shape reached decoding (400). Dashboard execution needs its own rejection of relay requests before board authorization, including a relay with a loopback peer. Leave board approvals unchanged.
