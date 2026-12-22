---
id: fbefd8c412c0
kind: test
title: 'End-to-end validation: the full supervision cycle through the service route, the SSH fallback, and a brand new host'
seq: 5044
status: todo
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:56.535829Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

End-to-end validation in a sandbox, two outposts of one owner, no person and no real account. Three runs with the same commands and the same records; each record names its route:
1. Service route only: a supervisor on outpost A runs the full cycle for a sprint manager on outpost B (start a session with a brief, assign, follow, decide, stop) through offer and remote call (one gate, metered).
2. B unpaired but reachable: the same cycle through the SSH fallback.
3. A brand new host with nothing on it, reachable only by SSH: the supervisor installs bashy there with the existing `bashy remote install` (no second installer), then pairs it or stays on the SSH fallback, then runs the same cycle.
Record what a first install needs today. rc.59 findings apply: the installer exits 1 at the 3-minute defaults limit on a small Linux host (0ed768532021); the macOS one-liner stalls inside an agent session (4c6ac09bd878).
Depends on Sprint 955 item A (b409deb98456: same-owner call with nothing pasted by hand); the remote-call error without a token is 955's 53adb5311130.
