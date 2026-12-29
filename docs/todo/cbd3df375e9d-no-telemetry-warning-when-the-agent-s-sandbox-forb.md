---
id: cbd3df375e9d
kind: bug
title: No telemetry warning when the agent's sandbox forbids the spool
seq: 1798146160
status: done
priority: p2
created: 2026-12-27T13:17:09.48433Z
assignee: pool-6xco5cnt72iyfaix
sprint: 961
sprint_id: f948f63f-d477-5dc4-b8f2-41abb592b51e
sprint_title: Agent Societies — Validate dhnt-lang against English on unseen handoffs
closed: 2026-12-28T11:38:59.014105Z
closed_by: pool-ynrqda2p6kzkttx6
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-27T15:55:27.947156Z
---

Inside a vendor's sandbox every bashy command prints 'bashy: telemetry disabled — spool: spool dir: chmod ...: operation not permitted'. The agent can do nothing about it and reads it in every output. A spool that may not be written because of permissions should be skipped quietly; other errors stay reported.
