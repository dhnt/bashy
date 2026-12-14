---
id: 238d660417b8
kind: bug
title: 'Review follow-ups 12-14: SIGHUP starts no fixer; drop bookkeeping durations; longer handoff turn check; skip bad standing records; peer notice never dropped; no redundant end wake'
seq: 4413
status: todo
priority: p2
labels:
    - sprint
    - chat
created: 2026-12-14T17:16:11.139531Z
---

Remaining follow-ups from the 2026-12-14 post-merge reviews (Sprints 862, 865,
866, 867 and todos 4304456d, 0230db63). Each is small; fix forward, a test
failing without each fix.

1. Closing the terminal starts a fixer. yoke pkg/chat/fix_session.go treats
   exit 130 and 143 as interrupts, but a closed terminal sends SIGHUP (exit
   129), which still starts a paid fixer run. Treat 129 like 130/143.
2. Bookkeeping claims skew durations. yoke pkg/weave/duration.go counts a
   claim submitted within seconds (a conductor claiming and submitting work
   done elsewhere) as a story duration; claude-opus5.5 feature stories show
   p50 0.35 s. Drop claim->submit intervals under a small floor (for example
   60 s) from the samples, and say how many were dropped.
3. The handoff turn check gives up too early. pkg/chat steerWithReceipt waits
   1 s for a turn start; codex took 40-50 s twice today and was reported
   "turn unconfirmed" both times though it started. Wait longer (for example
   60 s, returning as soon as the turn starts) or report "pending" and let
   `sprint handoff` recheck.
4. One tampered standing record breaks the whole summary. yoke
   pkg/standing/record.go Select returns an error on the first record that
   fails check(), so anyone who passes a reader one bad record blanks that
   agent's standing view. Skip and report invalid or conflicting records
   (count and cause in the output) instead of aborting.
5. A peer-request notice can vanish. bashy internal/agentos/room_peer.go
   reportRoomRequest posts to the first chain link that is not takeable; when
   every link is takeable it reports nothing, silently. Fall back to the
   steward (or the owner's mailbox) so the notice is never dropped.
6. Redundant reviewer wake on sprint end. yoke pkg/weave: with a reviewer
   seat, only the reviewer can end the sprint, so the end-of-sprint wake goes
   to the agent that just ended it. Drop it (the submit wake stays).
