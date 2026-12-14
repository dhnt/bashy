---
id: 970ad1aeef02
kind: feature
title: 'S870.3: sprint assign with no agent named uses the scored decision'
seq: 4416
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T17:41:29.783393Z
assignee: codex-3f22cd15
sprint: 870
sprint_id: 8ab00198-884b-5ed7-8349-3148868fbf18
sprint_title: 'Fleet dispatch: score assignments from quota, host and repo readings'
closed: 2026-12-14T18:58:09.312299Z
closed_by: claude-opus5.5
---

Design: docs/design-fleet-dispatch.md. Repo: yoke.
Problem: the utilization verdict is displayed but no caller acts on it; sprint assign picks by rating with quota only as a floor.
Behavior: bashy sprint assign with no agent named picks from the S870.2 decision (today ladder.ScheduleStory over seatPool, yoke/pkg/weave/sprint_assign.go and sprint_seats.go) and records why on the sprint thread. The existing UNDER-UTILIZED notice to the sprint manager carries the assign command. A named assign is unchanged.
Tests: an unnamed assign picks the scored agent and records the reason; a named assign is unchanged; an error names the cause and the next command.
Depends: S870.2.
Owner note 2026-12-14: critical to the unattended heal, repair and learn loops. First confirm where the act stage of that pipeline (docs/sprint-851-master-execution-plan.md) picks its agent; it takes the agent from the same decision. If that is not the unnamed sprint assign path, record the second call site on this story before coding. Test: a heal item with no agent named gets the scored pick.

Trace 2026-12-14 before coding: S851.3 auto goes through shape.Service.routeSourceTodo → weave.QueueFromTodo → addFromTodo. This queues a run without a worker. The separate selection point is weave.runWeaveStart, which currently requires an explicit tool. Mark source repairs on enqueue and use the shared decision at unnamed start so readings are current. Explicit starts keep their selection.

Compatibility: TestAssignDispatch cascade cases and TestSeatAssignL5FallsBackToL1 explicitly demand unnamed placement below the requested band. This contradicts the S870.2 floor for unnamed assigns. Keep below-floor fallback coverage on an explicit manual override and verify automatic selection refuses that work. Review scheduling is unchanged.
