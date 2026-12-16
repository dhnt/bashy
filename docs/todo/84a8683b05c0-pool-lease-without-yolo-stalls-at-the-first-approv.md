---
id: 84a8683b05c0
kind: bug
title: 'pool lease without --yolo stalls at the first approval prompt and nothing detects it: the steward''s Sprint 886 manager sat idle for 40 minutes holding the seat'
seq: 4545
status: done
priority: p0
labels:
    - steward
    - pool
reporter: claude-fable5.2
created: 2026-12-15T19:33:16.499815Z
assignee: pool-zmkcj3kwdpuzm3tn
sprint: 895
sprint_id: 328bb79b-66e5-55e5-978a-a529fedbaa7e
sprint_title: 'Every level watches the work it assigned: nudge, step in, reassign'
closed: 2026-12-16T02:08:49.461515Z
closed_by: claude-fable5.2
---

Seen 2026-12-15, build 8c45b64. The steward dispatched a manager for Sprint 886 at 18:52 UTC and journaled 'handoff turn started, instance working'. The seat was launched with --no-yolo; 40 minutes later its agent process had used under 4 seconds of CPU, the sprint was still unclaimed in backlog and no file had changed. Nothing reported the stall: the pool shows the seat as leased, the steward recorded it as working, the resource and supervise duties passed. Two gaps: (1) a dispatch made by an unattended caller should not produce a seat that needs someone at its terminal; either the caller passes --yolo or the handoff refuses and names the flag; (2) a leased seat with no progress (no claim, no output, no CPU) for N minutes should be found by the supervise duty and released or reported. Related: pool help says approvals are off by default and names --yolo.
