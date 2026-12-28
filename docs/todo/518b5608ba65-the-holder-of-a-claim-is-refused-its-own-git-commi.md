---
id: 518b5608ba65
kind: bug
title: The holder of a claim is refused its own git commit while another agent waits
seq: 1798146163
status: submitted
priority: p1
labels:
    - coordination
created: 2026-12-27T15:46:06.023614Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T16:36:12.775796Z
---

Agent A runs "bashy claim path:$PWD -- SCRIPT"; agent B waits for the same claim. When the script commits, the write guard asks for the project claim of A. That request stands in the queue behind B, who waits for A, so the commit of the holder ends with exit 9.

Done when:
1. A commit, push or merge inside a held claim that covers the folder needs no second claim and is not refused.
2. A third agent is still refused, and B gets its turn when A is done.
3. A folder that the held claim does not cover is claimed as before.
