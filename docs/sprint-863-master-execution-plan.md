# Sprint 863 master execution plan: on-demand Today and request delivery without a satellite

Written 2026-12-13 after review; trimmed with owner go. Stories: N1
`049b3164`, N2 `4993cc33`, N3 `d5f8a08e`, N4 `1d71232c`, N6 `513c46eb`.
N5 `99a710bc` (full cost study) moved to backlog; one 1k sizing point is in
N6. Hub-side notes are kept with the hosted plane; this plan refers to the
public wire contract only.

## Outcome

An online outpost with no satellite learns of a user or vendor assistant
request within a second, does the work locally and returns the result, and
renders Today only when someone asks or something changed. Satellite and chat
behaviour stay as they are. No deploy (release train 76eac0ea).

## Feasibility of the intended gains (evaluated before taking the sprint)

Measured inputs: the stories' own samples (Today render 3.5-11.3 s, about
1.8 CPU-s and 3.1-3.2 KB per render; idle 5 s check 0.1-0.7 ms CPU and 375
bytes on a reused connection; about 23 KiB server memory per wait) and the
intake pass trace in todo 889d8e8d (2.3 s warm, 5-6 s on refresh). Read from
code: the 1 m `today-push` and `today-views` jobs and the 15 m heartbeat
(`bashy/examples/today/runner/engine.bsh`), the digest that includes
`generated_at`, and the gateway pull that only `bashy weave conduct` runs
(3 s poll, lists every task; not started by default).

| Gain | Today | New design | Achievable? |
|---|---|---|---|
| Detect a chat post or request | chat: next minute job (mean ~30 s, worst ~60 s) plus intake pass; gateway requests: not delivered at all unless `weave conduct` runs | wait wakes on enqueue: p95 < 1 s; 5 s fallback: mean 2.5 s | Yes. The chat buffer already serves 25 s waits with in-process wake-up through the hosted ingress, so the timeout and wake path are proven. For gateway requests this is a new capability, not a speed-up |
| Idle CPU per outpost | ~1,440 renders/day × 1.8 CPU-s ≈ 2,600 CPU-s/day (≈3% of a core), plus heartbeat and `today-views` (unmeasured, N1) | 3,456 renewals/day × ≤0.7 ms ≈ 2.4 CPU-s/day, plus 96 heartbeats | Yes: about 94% less if the heartbeat still renders, about 99.9% if it resends the last snapshot |
| Idle bytes | ~4.5 MB/day of Today uploads (digest never matches) | ~1.8 MB/day of empty waits | Yes, modest (about 60% less); the stable digest (N4a) alone stops idle uploads |
| Fresh Today on request | stored snapshot up to ~1 min old | woken render: detection < 1 s + render 3.5-11 s | Partly. Total time is bound by the render, not by delivery. The sprint promises detection, not a sub-second Today; render speed is the next lever and is out of scope |
| Hub load at 1k online | none | 1k open waits (≤ 64 MiB), ~40 renewals/s | Yes at 1k, measured in N6. Larger tiers are the deferred N5 |

Risks and the design choices that address them:

1. **Detecting local change without rendering is the hard part.** Today
   aggregates many sources; there is no cheap change signal for most of
   them. Choice: render on request (a viewer or assistant asking for Today
   wakes the outpost through the wait) plus the 15 m heartbeat; local-change
   triggers only where a signal already exists.
2. **The hub serves the stored snapshot first.** Freshness on request needs
   the hub to wake the outpost when Today is read (serve the snapshot at once,
   ask for a fresh one). In N2 scope.
3. **One wait per outpost, not per seat.** Chat buffer waits today are per
   seat; N2's wait covers a host's seats and gateway requests together.
4. **A sleeping laptop gains nothing.** The stored snapshot and the existing
   catch-up remain the answer; N3 covers wake-up catch-up.
5. **Replicas.** The hub runs waiters in one owner process today; cross-replica
   signalling is added only if N1 finds more than one owner.

Verdict: the detection and idle-cost gains are achievable with the trimmed
design; the end-to-end Today response is render-bound at about 4-12 s and
is reported as such.

## Near-real-time path (verified against the code, 2026-12-13)

The request path for an outpost with no satellite, with the new design:

| Step | Mechanism | Expected time |
|---|---|---|
| assistant call enqueues a directive | existing gateway pull route, durable task row | tens of ms |
| wake the outpost's wait | new: signal from the enqueuing hub process to the wait owner, wait returns `pending` | one network round trip |
| fetch the directive | new: this host's pending work only | one round trip |
| execute | the outpost runs the bashy command | the command's own time |
| return the result | existing task events | one round trip |
| assistant sees the result | existing: the pull route re-reads task state every 200 ms for up to 25 s, from any hub process | ≤ 200 ms |

Overhead outside execution is about 0.5-1 s on a healthy network, so the
design gives close to real-time responses for work that finishes inside the
assistant's 25 s window; longer work returns `queued` with a task id, as it
does now. Today the same request reaches the outpost only if a
`bashy weave conduct` loop happens to run (3 s poll over every task); by
default it is never picked up.

Conditions the stories must hold, or the path degrades:

1. **Cross-process wake (N2).** Assistant calls are handled by any hub front
   end, while long-poll waits are held by one owner process. Without the
   signal, a request waits for the next renewal (up to 25 s). With it, a lost
   signal still costs at most one wait period.
2. **Host-scoped fetch (N3).** The fetch must read only this host's pending
   directives, so its cost does not grow with task history.
3. **Always-on waiter (N3).** The wait lives in the outpost's own daemon, not
   a scheduled CLI, and the 25 s renewal sits under common NAT idle timeouts.
4. **Today stream (N2, N4).** A fresh Today on request uses the separate
   Today pull stream, which completes only in the hub process that took the
   call; another process answers with a conflict and the outpost retries.
   That works with a single front end; with more, route the Today result
   through the task-event path above.

Cost: the owner accepts the planning cost estimates as valid (2026-12-13).
The wake signal and the host-scoped fetch add per-request work only; idle
cost stays as estimated.

## Phases

| Phase | Story | Repo | Host (role) | Depends on | Output |
|---|---|---|---|---|---|
| 0 | prep | umbrella | dev box | — | scrub + trim (this plan), coordinate with the Sprint 851 conductor, bump touched pins to heads |
| 1 | N1 baseline + trace | bashy, outpost | gate host | 0 | per-step timings and CPU/bytes for idle and active; source of truth and acknowledgement per request type; `today-views` cost; number of waiter owners in the gate hub |
| 1b | N4a stable digest | bashy `examples/today` | dev box (unit) | 0 | digest without `generated_at`; fixtures: timestamp-only no upload, real edit uploads, heartbeat forces |
| 2 | N2 wait endpoint | hub (private lane, this conductor) | gate host | N1 | wait per paired outpost over seats + gateway requests; wake on Today read; race, revocation and restart tests |
| 3 | N3 outpost waiter | outpost | gate host | N2 contract | one persistent waiter, 5 s fallback, legacy path for older hubs, idempotent acknowledgement, pause under a satellite |
| 4 | N4b on-demand render | bashy, outpost | gate host | N1, N3 | retire the 1 m jobs on install/upgrade with rollback, no duplicate jobs; render on wake and request |
| 5 | N6 verify | all | gate host | 2-4 | p50/p95 detection and total, zero idle renders, no lost or duplicate work, 1k sizing point, rollback handoff |

Phases 1 and 1b run in parallel; N2 and N3 overlap once the wire contract
is fixed at the end of N1.

## Acceptance

On the gate host with fakes only: p95 detection under 1 s on the wait and
within one 5 s interval on fallback; zero Today renders on empty waits;
satellite and chat behaviour unchanged; no lost or duplicate side effects;
one measured 1k sizing point; rollback to the prior schedule documented. No
deploy, no paid provisioning.

## Coordination

Sprint 851 (conductor `claude-opus5.5-s851`) touches bashy, yoke and outpost
and uses the gate host. Claims on the gate host and on pin bumps go through
`bashy claim`; changes to the outpost daemon and the scheduler are announced
on the message board before push.
