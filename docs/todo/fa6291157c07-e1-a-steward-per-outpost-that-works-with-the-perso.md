---
id: fa6291157c07
kind: story
title: E1 A steward per outpost that works with the person; full automation off by default
seq: 4712
status: done
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T22:01:54.171592Z
assignee: codex-gpt6.2-sol
sprint: 917
sprint_id: b994555f-6a8b-559d-8332-14e318452864
sprint_title: 'Auto evolve, started with the person: a steward per outpost, intake that works, triage as a human session'
closed: 2026-12-17T21:45:06.427293Z
closed_by: claude-fable5.2-s917
submitted_by: codex-gpt6.2-sol
submitted: 2026-12-17T20:21:13.81624Z
---

Owner, 2026-12-16: 'auto evolve: steward per outpost. Full auto disabled by default (not working as shown in this session); we start with HITL, i.e. work with the human first as before.'

Inspect first: what the steward does on its own today (its duties and schedule: gauges, triage, upkeep, hygiene, stall handling from Sprint 914 W2/W3 now on main), and which of those dispatch, reap, close or supersede without a person.
Then, smallest: one setting, shipped OFF, that gates every such action; with it off the steward observes, records and proposes, and acts only when the person says so in a session. Turning it on is the person's act, per outpost. Evidence for the default: on 2026-12-16 the unattended chain closed little, left about 100 branches and was stopped by the person.

## Inspection (2026-12-17, conductor; read-only, file references in yoke and bashy at the 12-17 heads)

One switch exists: the file `shape/auto.off` under the bashy home, set with `bashy shape auto`. Automation is ON unless the file exists (`yoke/pkg/shape/state/auto.go`, `AutoEnabled`). It gates the triage, supervise and genie duties. The steward service ships disabled and starts `watchStewardDuties` (`bashy/internal/agentos/steward_supervise.go`, duty list in `steward_duties.go`).

Actions taken with no person, and what gates each today:

| Action | Where | Gate today |
|---|---|---|
| Triage: leases a seat, writes an outcome on each queued finding | `bashy/internal/agentos/triage_duty.go` | `auto.off` |
| Supervise: leases a supervisor seat briefed to run the sprint, accept, commit, end, or create a sprint for a todo | `supervise_duty.go`; `yoke/pkg/ask/supervise.go` | `auto.off`; owner approval or host rule for sprints and todos, fixes allowed by default |
| Stalls: tell, nudge, then reap (push branch, stop manager, park sprint, release claims) | `stalls_duty.go`; `yoke/pkg/weave/steward_stalls.go` | none |
| Hygiene: ends finished sprints as the steward | `hygiene_duty.go`; `weave/steward_hygiene.go` | none |
| Genie: generates and opens shaped-app candidates | `genie_duty.go` | `auto.off` |
| Resource alarm: frees space, then calls `bashy fix` | `steward_resource_alarm.go` | `BASHY_FIX=off` (default on) |
| Upkeep: replaces the bashy binary | `upkeep.go` | `BASHY_UPKEEP*`, settings; shipped mode apply |
| Tool upgrade | `steward_duties.go` | a shipped rule allows it |
| Shape: activates a candidate; source triage queues a fix | `yoke/pkg/shape/autonomy.go`, `shape/triage.go` | per-app level (unset = observe) and `auto.off` |
| Worker-stall ladder: nudge, step in, reassign | `weave/sprint_worker_stall.go` | the monitor's `--act` flag |
| Heartbeat: reaper, quota kill, autopilot merge runs | `weave/weave_heartbeat.go`, `weave_immune.go`, `weave_autopilot.go` | only by not running it |
| Supersede | `weave/sprint_supersede.go` | command only |

Smallest change that meets the story: the one existing switch becomes OFF unless turned on (the person's act, per outpost, with `bashy shape auto` or its steward equivalent), and the ungated mutators check it: reap and park, end a sprint as steward, reassign, the supervise and triage leases, shape activation, the resource alarm's fix, upkeep's binary replace. With it off each duty still observes and records what it would have done, as a proposal the person sees. Not determined by the inspection: what a live steward agent does outside its duties; the reaper rules in full; `bashy sdlc serve`.
