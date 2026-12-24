---
id: c4e81f7a2d06
kind: bug
title: a session that stops on a vendor error or plan limit is reported to nobody
seq: 5143
status: assigned
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T01:46:01.46626Z
assignee: codex-gpt6.3-astra
sprint: 970
sprint_id: 8c773beb-4853-595c-987d-03a3ef05b069
sprint_title: A stopped agent is reported, and a message shows who sent it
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
