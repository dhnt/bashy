---
id: ebb4a18f287b
kind: bug
title: 'Model friction: truthful turn check; release claims at handback; sprint/todo wait verb; bypass costs points not the whole score'
seq: 4429
status: done
priority: p1
labels:
    - sprint
    - workflow
created: 2026-12-14T18:17:29.713285Z
closed: 2026-12-14T18:32:49.396556Z
---

Friction from the 2026-12-14 session (docs/model-plan-work-review-session.md
section 6). Owner said fix them. Four small product fixes; a test failing
without each.

1. "turn unconfirmed" on every handoff. `bashy sprint handoff --to` and
   `bashy chat steer` reported "turn unconfirmed" on every steer today, though
   todo 238d6604 lengthened the wait and codex started each time (40-60 s
   later, or after the reviewer pressed Enter once). Find the root cause first
   (is the wait applied on these paths, is the turn-start event emitted by the
   codex TUI binding at all, is the event file read) and record it. Then the
   command reports the truth: "turn started" when it did, otherwise "pending:
   check with bashy chat sessions" and the --enter fix only when the line is
   visibly waiting in the input box.
2. Finished sessions keep the umbrella claim. Twice a session that had
   finished (todo 238d6604, then Sprint 868) still held a live repo claim on
   the umbrella; Sprint 868's pin bump waited 8 minutes. Release the holder's
   repo claims when it hands a sprint back (`sprint handoff --to`), when it
   submits its last open story, and when a todo it is working is closed by it.
   `bashy claim list` shows how long a live claim has been idle.
3. A reusable wait on the board. The reviewer wrote ad hoc board watchers five
   times today and three matched the wrong entries (three-strikes rule: make it
   a verb). `bashy sprint wait N --for taken|handback|submitted|done
   [--timeout D] [--json]` blocks until that event appears on the sprint's
   thread after the call (or the given --since), prints the matching entry, and
   exits non-zero on timeout with the state it saw. `bashy todo wait ID --for
   done` likewise.
4. One missing Agent: line zeroes the scorecard. Owner decision 2026-12-14: a
   detected bypass costs points instead of auto-failing the whole score. Make
   `detected-bypass` a deduction (scaled by the share of the sprint's commits
   flagged), keep it listed on the scorecard, and keep `must` enforcement
   unchanged. Sprints 859, 862 and 865 should rescore above 0 with their real
   components.
