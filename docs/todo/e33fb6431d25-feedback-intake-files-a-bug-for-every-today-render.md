---
id: e33fb6431d25
kind: bug
title: feedback intake files a bug for every Today render's own cancelled or failing reads (exit-141, exit-1, anomaly), so Today changes every minute
seq: 4376
status: done
priority: p1
created: 2026-12-14T11:30:37.024564Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T12:10:10.946457Z
closed_by: claude-opus5.5-s863
---

Found 2026-12-14 by Sprint 863 N1 on the gate host (sandbox HOME, fake hub, bashy fa916942 = after Sprint 851). Each 'bashy today --json' / 'today push' files new fb- todos in the steward store: 'today anomaly', 'inbox exit-141', 'todo exit-141', 'sprint status exit-141', 'sprint exit-141', 'apps list exit-255', 'apps exit-255', 'profile exit-1', 'profile show exit-1', 'commands exit-1', 'skills anomaly', 'app exit-1': 7 then 12 open after three renders in a fresh HOME. exit-141 is SIGPIPE from slow reads that Today cancels at its deadline (expected, not a failure); exit-1/255 are reads with no pairing or no apps in a fresh HOME. Effects: (1) Today's 'N new todos' and newest time change every render, so the 1m push uploads every time (defeats S863 N4a and the sprint:status fix fa916942); (2) noise bugs for the person and the autopilot. Expected: a child ended by its caller (SIGPIPE/cancel) is not captured; an expected non-zero (no pairing, nothing installed) is not a bug; repeats dedupe. Classify: product defect in the S851 intake capture. Repro: fresh HOME, bashy-defaults apply, run bashy today --json three times, bashy todo list. Blocks S863 N4 acceptance (idle render unchanged).
