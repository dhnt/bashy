---
id: f90105f82a17
kind: enhancement
title: bashy claim inside itself waits for itself
seq: 1798146166
status: done
priority: p1
created: 2026-12-27T16:01:50.788295Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
closed: 2026-12-28T11:40:29.855455Z
closed_by: pool-ynrqda2p6kzkttx6
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T16:36:13.103217Z
---

bashy claim NAME --wait 5m -- CMD, where CMD asks for the same NAME again, waits for itself until the time is over and then fails. Agents write this when a script and the script it starts both take the claim. Inside a live hold of its own the second request should run its command at once and leave the claim to the outer one, as @claim does. Another command of the same agent that is not started below the hold must still wait its turn. Done when a nested claim runs, a parallel one of the same agent waits, a stale marker in the environment grants nothing, and the outer hold lasts until its own command ends.
