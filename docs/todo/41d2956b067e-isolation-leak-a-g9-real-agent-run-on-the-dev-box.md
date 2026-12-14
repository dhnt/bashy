---
id: 41d2956b067e
kind: bug
title: 'Isolation leak: a G9 real-agent run on the dev box, in a fresh isolated HOME/BASHY_HOME with a scratch bashy build, re-registered the REAL user''s today push schedule (every 1m + 15m heartbeat) to the scratch binary path; when the scratch dir was deleted, today push failed silently from ~09:32 and Duet/Dots showed a stale today (owner saw 9:30 data at 12:00). Root cause to find: which store the schedule entries live in and why it is outside the isolated home (or the run symlinked it in); also today push failing must surface (today shows ''last pushed N min ago'' / a Needs-you item), not stay silent. Repaired 12-03 by re-running bashy today install with the installed binary.'
seq: 4345
status: done
priority: p0
created: 2026-12-13T20:02:30.279061Z
assignee: claude-opus5.5-s849
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-14T01:49:17.646779Z
closed_by: claude-opus5.5-s849
---

Root cause (12-13): the scheduler store is not under BASHY_HOME. coreutils pkg/schedule statePath() = $BASHY_SCHEDULE_STATE else os.UserConfigDir()/bashy/schedule.json (HOME-derived; macOS ~/Library/Application Support/bashy), while every other bashy store follows BASHY_HOME. today install (examples/today/runner/engine.bsh registerPushSchedule) registers 'every 1m <bashyBinary()> today push' + 15m heartbeat there, with bashyBinary() = BASHY_SELF/BASHY_EXE (the scratch build). The G9 run isolated BASHY_HOME but its install step ran with the real HOME (the driver and scratch home were deleted, so the exact step can't be replayed), so the real store got the scratch binary path. Product fix kept outside core (owner: core lean/frozen): today install pins BASHY_SCHEDULE_STATE=$BASHY_HOME/schedule.json when BASHY_HOME is not the person's default home, and refuses to schedule a binary in a temp dir into the default store (fix named). Silent failure: today adds a Needs-you item when the last successful push is >20 min old (heartbeat is 15 min) or never happened, naming bashy today push / bashy today install. Classification: product defect (store not following BASHY_HOME) + venue (driver HOME).
