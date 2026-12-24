---
id: c4e81f7a2d06
kind: bug
title: a session that stops on a vendor error or plan limit is reported to nobody
seq: 5143
status: done
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T01:46:01.46626Z
assignee: codex-gpt6.3-astra
sprint: 970
sprint_id: 8c773beb-4853-595c-987d-03a3ef05b069
sprint_title: A stopped agent is reported, and a message shows who sent it
closed: 2026-12-24T03:39:09.518429Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T02:15:58.469547Z
---

Seen 2026-12-24, twice within 20 minutes; the owner found both and called it a
bashy defect.

- zcode (Sprint 968): the vendor answered "Usage limit reached for 5 hour ...
  will reset at" at 01:13:58Z and the turn failed after its retries. The session
  sat idle from then on.
- muse (Sprint 965): context compaction failed at 00:58:45Z with a vendor 403.
  The session cannot continue. A steer at 01:40Z only failed again.

Both sessions held a sprint lease. bashy ran both, had both screens, and both
vendors write the failure to their own session log as a structured record
(zcode: event "turn.failed"; muse: a compaction fallback with can_continue
false). bashy said nothing: session lists still showed "steerable", the claims
"live", and the reviewer reported both as in progress for 45 minutes.

Cause: pkg/agentpty/gate.go ClassifyGate knows login, trust, key and survey
prompts. A failed turn, a reached plan limit and a session that cannot go on
have no kind, so nothing is recorded and nobody is told.

Wanted, smallest form:

1. bashy detects that a session it runs has stopped on a vendor error, from the
   vendor's own session record or hook where there is one, and from the still
   screen otherwise. It keeps three cases apart: a limit with a reset time, an
   error the next turn may pass, and a session that cannot continue.
2. The session card says so (state, reason, since, reset time in UTC), so
   chat sessions, claim list and the sprint card stop calling it live.
3. One notice, not one per retry, goes to the supervisor: the holder of the
   sprint's reviewer or manager seat that briefed the session. With no such
   seat it goes to the person who started the session. It names the session,
   the sprint and story, the vendor's own words, and the next command: wait
   until TIME, or start a fresh session and take over the sprint.
4. A steer to such a session is refused with that reason, not queued.

Must keep working: an agent that quotes such an error in its own text, or in a
tool's output, raises nothing (same rule as 9264e6ceb8f2). A retry that
succeeds raises nothing. No key, account name or prompt text in the notice. No
switch to another model, key or paid route by itself.

Done when recorded, redacted samples of both failures raise exactly one notice
to the supervisor within one minute with the right case and reset time, on fake
vendors, and the two must-not cases stay silent.

## Evidence before implementation, 2026-12-24

- ZCode's [session guide](https://github.com/zai-org/ZCode/blob/main/apps/zcode-cli/docs/usage/06-sessions.md) identifies a session by sessionId. Its [hook list](https://github.com/zai-org/ZCode/blob/main/apps/zcode-cli/docs/usage/09-hooks.md) has Stop and a tool failure event. A failing tool alone does not mean the turn failed. Use the CLI JSONL log. The 01:13:58Z sample had event turn.failed, status failed, error.cause.code model_rate_limited, a five-hour usage limit and reset text 2026-12-24 11:44:58. The final turn event, not an attempt count, distinguishes exhaustion from an intermediate provider retry. Success is turn.completed.
- Muse Code documents an [append-only event log](https://dev.meta.ai/docs/muse-code/interactive) and [hooks including StopFailure and PostCompact](https://dev.meta.ai/docs/muse-code/extending). Use the existing session.jsonl without installing hooks. The 00:58:45Z sample had a runtime.session event context_compaction_fallback with reason hard_threshold_failed and can_continue false, then a failed terminal event for the same run containing HTTP 403. A summary fallback or tool error in isolation is insufficient. The observed recorded_at unit is Unix microseconds.
- These are observed fields, not promises of format stability. Match only the launched vendor session. Missing or unfamiliar records cannot establish failure. Require independent still-screen evidence in that case. Emit allowlisted phrases and time data only.
- Prefer a supplied offset or epoch. Only for ZCode, an unzoned reset can be interpreted as UTC+08 if strictly inside the future stated window, including the end. This is an inference, not a documented zone. Label the sample result 03:44:58Z inferred. Otherwise keep the original safe date text and mark reset unknown. Allow steering after the inferred time or after the entire window for an unknown time. Neither proves recovery. Clear on success, or at a verified reset. A later failed turn can notify again. A transient error remains steerable.

codex-gpt6.3-astra rejected story c4e81f7a: Reviewer reproduced stale bindings on conversation reset and a lost notice on card write error. Track the exact vendor process across conversations and retry card writes independently of notices.

### Reset evidence and review, 2026-12-24

- The old watcher pinned the first log stream and could miss a later conversation. The pinned ZCode CLI source (a4b44451) implements /new by replacing the app in tui-prompt-handler.ts. create-app.ts allocates a session and registers it. sqlite-session-store.ts records session_id and process_id in session_runtime_presence. A second bootstrap with the same directory is insufficient. Read only the unique session for the PTY child PID, falling back to the screen if the table is absent, ambiguous or inaccessible. No reliance on an echoed slash command.
- The [Muse interactive guide](https://dev.meta.ai/docs/muse-code/interactive) describes /clear and /new. A local session.started event linked the previous session stream. Both logs had runtime.session.route_facts with matching process IDs. Follow the newest route for the launched PID and ignore late rows from earlier streams. Never pair compaction evidence across streams.
- A failed room card update also returned before notification. Retry the mark independently of sending the notice.
