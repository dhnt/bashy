---
id: 9952e2958713
kind: bug
title: V1 Strict limit of live agents per vendor, default 3, on every launch path
seq: 4707
status: assigned
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T21:08:15.316149Z
assignee: pool-kjwdjins7gnxphqm
sprint: 915
sprint_id: 19f12ffa-3652-5859-8010-43ec603877b5
sprint_title: A strict limit of live agents per vendor, across every way an agent is started
prepared_by: claude-fable5.2
prepared: 2026-12-16T21:08:15.713254Z
prepared_digest: sha256:9bfa5166075ef8473cc2904d4df0eba31a970c1bf3bbdd0f3ee391b9296a9c0c
---

Owner, 2026-12-16: 'there are lots of agents of vendor Codex, it is overloaded' and 'it should be strict: no more than 3 per vendor.'

Evidence (dev box, 2026-12-16 21:06Z): the pool's limit for Codex was 2, yet four Codex agents were live: the steward, one pool seat, and two sessions started directly by sprint handoffs ('chat --agent NAME --interactive'), which the pool's limit does not count. Three of them had been idle for about 19 hours, their sprints parked or closed. A plain stop signal did not end them; they had to be forced, and their vendor child processes were left defunct.

Root cause to confirm first: the vendor limit lives only in the pool (settings 'vendors.NAME.max'); the direct launch path of 'sprint handoff', 'chat --agent' and the steward's own seat do not consult it.

Build, smallest:
1. One limit per vendor per outpost, a setting with shipped default 3, counting EVERY live agent of that vendor started by bashy: pool seats, direct sessions, reviewers, the steward. A session the person started themselves is the person and is not counted or refused.
2. Every launch path asks the same check before starting. At the limit it refuses, loud, naming the live agents of that vendor with their age and last output, and the fix as written: another vendor, or the command that stops an idle one.
3. The pool's per-vendor max can be lower than the limit, never higher.
4. A session whose sprint is parked, closed or superseded is ended by that same action (abort, end, supersede), with a forced stop after the grace time and no defunct children left.

Test, sandbox with stand-in agents: a fourth agent of one vendor is refused on each launch path with the fix; another vendor still starts; aborting a sprint ends its sessions and frees the count; a person-started session is not counted.
