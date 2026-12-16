---
id: 0f85e1e2ea4f
kind: bug
title: 'W5 No dead ends: every stage of a story and a sprint has an event that moves it on'
seq: 4701
status: assigned
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T18:25:00.788336Z
assignee: pool-wgx757vwbszmsc3c
sprint: 914
sprint_id: 9e692da2-1859-563c-8b27-568d29dda926
sprint_title: 'The workflow loop, first iteration: see real progress, act on stalls, close what is done'
prepared_by: claude-fable5.2
prepared: 2026-12-16T18:25:01.186073Z
prepared_digest: sha256:9f4536c6eff83ed1c7b45179f930bad34dc3f000fc7206c8cb40e60b7407da84
---

Owner, 2026-12-16: 'fix the defects first, for the autonomous feedback loop and the sprint lifecycle; ensure events exist to fire and transition the stages.' KISS.

The graph and its tables are docs/design-feedback-loop-graph.md. W1 to W4 give most stages their event. This story closes the dead ends that remain, each with one timed event raised by the steward's existing schedule, and proves the whole table.

Defects (a stage with no event that leaves it):
1. PARKED (a reaped or aborted sprint): nothing triggers its review. Fix: after the set time the steward posts one item upward naming the sprint and what was saved, and repeats at the interval until the sprint is re-prepared, superseded (W4) or closed.
2. SUBMITTED with no manager on the sprint: it waits for ever. Fix: after the set time the steward assigns a manager from another vendor than the author, who reviews and accepts by the normal rule. The steward does not accept.
3. HOLD (W3): posted once, then silent. Fix: reposted at the interval with the current numbers until the mark is cleared, and cleared by itself when the numbers fall back.
4. READY and never dispatched: nothing ages it. Fix: after the set time it returns to todo with the reason, so it is prepared again before use.
5. SPRINT IN PROGRESS with no manager and no run (lease free, nothing submitted): today it reads 'doing' for hours. Fix: treated as stalled by W2 (nudge has nobody to reach, so it is parked with the note).
6. Every transition of a story and of a sprint writes one event to the board's record with from, to, who and the trigger, so 'bashy otel query marks' and the graph read the same source. List the transitions that write none today and add them.

Each time is a setting with a shipped default; reuse the stall resolver. No new store, no new verb.

Test, sandbox, no person: one table-driven test walks every state of the graph for a story and for a sprint and asserts that, with nobody acting, an event fires within its time and the item leaves the state or an item is posted upward; and that every transition made in the test left its event.
