# Sprint 970: a stopped agent is reported, and a message shows who sent it

Status: planned 2026-12-23 after the owner called the first item a bashy
defect. Hosts by role.

## Goal

The supervisor learns within a minute that a session has stopped and why, and
every message between agents shows its real sender.

## Stories, in order

| # | Story | Pri | Pts | Work |
|---|---|---|---|---|
| 1 | `9264e6ceb8f2` false login prompt | p1 | 2 | the gate keys on a real prompt, not on quoted words; same file as 2, so first |
| 2 | `c4e81f7a2d06` stopped session reported to nobody | p0 | 5 | detect, mark the session, one notice to the supervisor |
| 3 | `41e7daeeeec7` sender shown as the owner | p1 | 3 | steer and board message carry the agent and who started it |

## Rules

- Contract first: the sender cases go into `shapeware/agent-identity`, the
  notice to the supervisor into the chain-of-command surface.
- Recorded and redacted samples only. No real account, no key, no paid call.
- bashy never changes model, key or billing route on its own.
- No new daemon, board or message type: the session card, the room timeline
  and the existing board message carry it.

## Prior art

Inside: `ClassifyGate`, `GateBroker` and `DialogGuard` (yoke
`pkg/agentpty/gate.go`) already watch a still screen; `pkg/llmbudget` knows
plan windows and reset times; the room timeline has a notify event; sprint
cards name the lease holder and reviewer. Related and not in this sprint:
`a75ac15eba74` (wake the requester after an answer), `d2469aa149a6` (measure
vendor quota).

Outside, common practice: a process supervisor reports a failed unit once and
separates "retry later" from "gave up" (systemd, Erlang supervisors). The
idea is taken, no code. Vendor hooks for a failed turn: story 2 checks each
vendor's own documentation at the source and records what exists before use.

Pitfall: text on a screen is untrusted. An agent, a web page or a file can
print an error or a login prompt. So a vendor's structured record is preferred,
the screen is a fallback, and the notice only informs. It never approves,
answers or restarts anything.

## Checks

Tests per case on fake vendors; the two must-not cases (quoted text, a retry
that succeeds); the agent-identity and chain-of-command judges on the gate
host on the final pins, after Sprints 967, 968 and 969. No deploy, no release.
