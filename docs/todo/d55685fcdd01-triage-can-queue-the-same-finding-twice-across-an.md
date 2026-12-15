---
id: d55685fcdd01
kind: task
title: Triage can queue the same finding twice across an early recurrence
seq: 4478
status: todo
created: 2026-12-15T14:18:39.032069Z
---

Reproduced in a sandbox during S880.1. File a finding, mark it done and file it again before the first triage tick. The initial and recurrence titles generate distinct pending needs for the same store and ID. Triage applies the first outcome, then UpdateFinding fails with finding changed during triage on the second. Cover the case in the triage duty.
