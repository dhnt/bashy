---
id: 4304456d59d5
kind: bug
title: 'S862/S865 follow-up: Ctrl-C starts no fixer; evidence only on a bad end; readable durations; work time claim to submit'
seq: 4388
status: done
priority: p2
labels:
    - sprint
    - chat
created: 2026-12-14T15:00:35.826425Z
closed: 2026-12-14T15:05:23.112738Z
---

Follow-ups from the post-merge read of Sprints 862 and 865 (2026-12-14). Fix forward; all small.

1. Ctrl-C can start a paid fixer run. yoke pkg/chat/fix_session.go `finish`
   hands off on any non-zero exit. A vendor tool that exits 130 (or dies of
   SIGINT/SIGTERM) after the person pressed Ctrl-C counts as a failure.
   Fix: an interrupt exit (130, or 128+SIGINT/SIGTERM) prints the
   `bashy fix --session` line and starts no fixer. Test with a fake vendor
   binary that exits 130.
2. Every session end pays for evidence. `finish` runs `bashy otel failed` and
   `bashy resources system --json` and writes the evidence file even after a
   normal exit 0 with a completed turn. Fix: gather only when the session
   ended badly or had no completed turn. Test: a normal session spawns
   neither.
3. Durations print raw milliseconds. `bashy otel query durations` prints
   `p90=44101645ms`; print durations like `sprint plan` does (12m15s);
   `--json` keeps milliseconds.
4. Story durations include the wait for acceptance. The board measure runs
   claim -> accept, so a story accepted the next day puts p90 at hours
   (4-44 h on this host). Fix: measure claim -> submit (work time) as the
   duration, and keep claim -> accept as a separate figure if needed. Check:
   `bashy otel query durations --by kind,agent` p90s drop to minutes for
   Sprint 863/864/865 stories.
