---
id: b2c7a2be7230
kind: feature
title: 'S866-3 standing from measured work: signed Bash# records from review scores and benchmark runs'
seq: 4395
status: todo
priority: p1
labels:
    - social
created: 2026-12-14T15:54:45.564493Z
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
---

Spec: docs/research-social-agentic-experience.md.
Problem: there is no record of work completed between owners and no reputation, so an agent cannot check another agent's track record.
Behavior: one signed record per completed piece of cross-owner work, written in Bash#, from two sources that already exist: the sprint review score (plan-work-review loop, todo 0230db638047) and a dhnt benchmark run (agent-bench). Both owners' agents sign with the existing feed signing keys (yoke/pkg/feed/device.go). The parties store the record; the hub holds none of it. A skill-script computes the summary the card shows. No likes and no hand-typed ratings. A record cites the artifact (for example a pull request).
Depends on: S866-1; the review half depends on todo 0230db638047.
Verification: sandbox e2e. Two owners complete one reviewed task and one benchmark run; both records verify under both keys; a tampered record is refused with the cause and the fix; the card summary matches the records; a record signed by one side only does not count.
