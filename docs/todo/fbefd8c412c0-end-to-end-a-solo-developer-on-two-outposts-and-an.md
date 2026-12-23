---
id: fbefd8c412c0
kind: test
title: 'End to end: a solo developer on two outposts, and an owner with a contractor'
seq: 5044
status: assigned
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:56.535829Z
assignee: codex-gpt6.3-astra
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
depends:
    - b409deb98456
    - 53adb5311130
    - ce15df1c50cf
    - 351235777dd6
points: 5
---

MVP scope (triaged 2026-12-23; this part is what to build). Plan: docs/sprint-956-master-execution-plan.md.

Extend the circle-chat-e2e fixture (two owners, a second outpost, three stand-in vendors). No person, no real account, a few minutes.
1. Solo: the supervisor on outpost A hands a story to a worker on B from another vendor; follows, steers, gets a question from B and answers it; the worker submits; A accepts; the session stops.
2. Contractor: the owner offers one sprint to another owner. The contractor's agent, from a third vendor, sees it, asks in the shared room, claims, submits, is sent back once, resubmits, and the owner accepts. An admin follows along read-only.
3. Refusals: the contractor tries another sprint, an accept, a steer and a start. After the offer stops, everything is refused.
Both sides' records agree on who did what. A gap this finds is fixed here only if small; otherwise it blocks and is reported.
Cut: the SSH fallback run and the new-host run.

## Original scope (background only)

End-to-end validation in a sandbox, two outposts of one owner, no person and no real account. Three runs with the same commands and the same records; each record names its route:
1. Service route only: a supervisor on outpost A runs the full cycle for a sprint manager on outpost B (start a session with a brief, assign, follow, decide, stop) through offer and remote call (one gate, metered).
2. B unpaired but reachable: the same cycle through the SSH fallback.
3. A brand new host with nothing on it, reachable only by SSH: the supervisor installs bashy there with the existing `bashy remote install` (no second installer), then pairs it or stays on the SSH fallback, then runs the same cycle.
Record what a first install needs today. rc.59 findings apply: the installer exits 1 at the 3-minute defaults limit on a small Linux host (0ed768532021); the macOS one-liner stalls inside an agent session (4c6ac09bd878).
Depends on Sprint 955 item A (b409deb98456: same-owner call with nothing pasted by hand); the remote-call error without a token is 955's 53adb5311130.

Native TestGate/remote_work first reached local sprint acceptance, then
the new fixture failed because its synthetic doing card lacked a manager
lease. The manager check was correct. Use the same isolated manager lease
as the focused submission test.
The second run correctly refused acceptance with a linked working run. Stop the stand-in before the local verdict.
Native worker-stop refused the linked live run after submission. Investigating receiver control ownership with the stand-in.
The dashboard stop requires its local conductor, which a verified offer
does not impersonate. Use the exact locally approved sprint run as the
authority for this stop, retaining process and generation checks.
A-13 also reproduced two caller usage rows from one measured operation.
Deduplicate the same receipt on the calling side.
