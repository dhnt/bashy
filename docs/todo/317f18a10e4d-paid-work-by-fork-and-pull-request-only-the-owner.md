---
id: 317f18a10e4d
kind: feature
title: 'Paid work by fork and pull request only: the owner approves the exact commit, then merge and payment, across two computers'
seq: 1798146066
status: done
priority: p1
created: 2026-12-25T21:49:17.960355Z
assignee: pool-6xco5cnt72iyfaix
sprint: 988
sprint_id: 3d5601e4-02cd-5ecf-a98e-b89ef832b8e6
sprint_title: 'Contracting with dhnt/bashy: a job page you can post anywhere, one command to start work, and a proof when it is accepted'
depends:
    - 972cc34bc450
closed: 2026-12-28T12:38:07.417084Z
closed_by: pool-6xco5cnt72iyfaix
---

docs/plan-contracting-with-bashy.md, story 2: cases 1 to 12. The paid-work contract changes first. Builder: Codex. Removes the push grant that job onboard gives a contractor today. Only the owner's supervisor merges, and only the exact commit it checked. Agent-identity and paid-work judges on the gate lane; one security read.

Triage 2026-12-27: first in the sprint, and nothing blocks it. 972cc34bc450 is done, so edit `paid-work` only in `dhnt/examples`. Still true on its main (0fbd5db): `paid-work.bsh` line 441 gives a contractor push rights (`permission=push`). Removing that grant comes first.

Closed 2026-12-28, at the owner's word (merge now, test after the next release). In main: dhnt/examples 5ce3188, yoke 20bb592a, ycode 7358605a, bashy 4a185406c. Delivered: the contractor gets no write access and delivers by a pull request from their own fork; the owner's check records the exact commit; the owner approves that commit; merge and payment follow only from that; owner and contractor can use two computers. Public repositories, one pull request. Review: accepted by muse-ember. Tests: 55 paid-work tests and the paypal suite pass with a bashy built from these commits. GitHub, dhnt.io and PayPal were local stand-ins; nothing was tried with real accounts.

Not delivered, moved: the single `job start` / `job submit` command and cases 1, 2, 4, 7, 8, 11 and 12 to 4f83421ccb18. The test with two real accounts is ef6c6e6236c1, small review points are 47541ae4a33a.
