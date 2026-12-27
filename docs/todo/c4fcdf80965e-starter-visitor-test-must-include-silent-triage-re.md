---
id: c4fcdf80965e
kind: test
title: Starter visitor test must include silent triage reports
seq: 1798146106
status: done
priority: p1
labels:
    - release
created: 2026-12-26T21:26:16.919549Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-27T08:36:56.850909Z
closed_by: claude-opus5.6
submitted_by: codex-174a20cf
submitted: 2026-12-26T21:35:31.543499Z
---

The visitor fixture creates a linked pending request but checks the human approval list. Since yoke d2f81b95 the default list omits silent reports, including this risk-free triage request. The released rc.61 fixture already omits --reports. Match the team-triage reader by explicitly requesting reports in pendingVisitorTriage. Keep the decision guard and all request, holder and routing assertions unchanged. Verify recipe-visitor-aoc through the container gate.
