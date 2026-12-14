---
id: 27e63952b0a2
kind: bug
title: a resource alarm reaches an agent that recovers the host
seq: 4383
status: done
priority: p1
labels:
    - otel
created: 2026-12-14T13:46:39.679066Z
assignee: claude-fable5.2
sprint: 865
sprint_id: fe415028-0903-5fe4-85cf-9460aac4d368
sprint_title: Agents fix agent-tool failures; managed tools upgrade themselves
closed: 2026-12-14T14:50:29.995373Z
closed_by: codex-gpt6.2-sol
---

Problem (seen 2026-12-14 on the dev box): the disk went to 1.1 GB free and builds failed with 'no space left on device'. bashy already had the facts: 'bashy resources watch' was alarming on disk use (warning at 85 percent, value 94 percent), 'bashy resources system' shows live CPU, memory and disk, and 'bashy resources pressure evaluate' runs a policy-gated reclamation pass. Nothing ran them on a schedule and nothing acted on the alarm; a person had to call an agent in.

Owner (2026-12-14): a session that simply stops is an auto heal/repair opportunity on any OS; the cause is often the host (a misbehaving tool using up disk, memory or CPU, or a system bug). Telemetry should help recover such cases.

What bashy needs to do:
1. Sample on a schedule: a steward duty runs 'bashy resources watch --once' (state and hysteresis already persist between runs) and, on pressure, 'bashy resources pressure evaluate'.
2. Act on the alarm: a critical alarm that the reclamation pass did not clear is handed to an agent through the same handoff as Sprint 865 S1, with the alarm, the live system view, the workloads and directories attributed by the existing observations, and the failed commands of the window as evidence. The agent recovers with the stack's own tools.
3. Decisions: freeing a cache the policy already allows is the release seat's call; anything else that deletes carries the delete tag and reaches the person as go/no-go with the sizes named.
4. One alarm, one handoff: re-notifies of a still-alarming resource do not start a second agent.

Not a new store and not new metrics: the host observations exist. Correction to this todo's first version, which said no resource history existed.

Tests (fake host observations, fake fixer, no real deletion): a critical disk alarm starts one handoff with the evidence; a warning starts none; a cleared alarm starts none; a re-notify starts none; a delete outside policy stops at the person.
