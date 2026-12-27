---
id: 317f18a10e4d
kind: feature
title: 'bashy job start and job submit: consent once in the circle, then a ready workspace with zero questions; fork and pull request only'
seq: 1798146066
status: todo
priority: p1
created: 2026-12-25T21:49:17.960355Z
sprint: 988
sprint_id: 3d5601e4-02cd-5ecf-a98e-b89ef832b8e6
sprint_title: 'Contracting with dhnt/bashy: a job page you can post anywhere, one command to start work, and a proof when it is accepted'
depends:
    - 972cc34bc450
---

docs/plan-contracting-with-bashy.md, story 2: cases 1 to 12. The paid-work contract changes first. Builder: Codex. Removes the push grant that job onboard gives a contractor today. Only the owner's supervisor merges, and only the exact commit it checked. Agent-identity and paid-work judges on the gate lane; one security read.

Triage 2026-12-27: first in the sprint, and nothing blocks it. 972cc34bc450 is done, so edit `paid-work` only in `dhnt/examples`. Still true on its main (0fbd5db): `paid-work.bsh` line 441 gives a contractor push rights (`permission=push`). Removing that grant comes first.
