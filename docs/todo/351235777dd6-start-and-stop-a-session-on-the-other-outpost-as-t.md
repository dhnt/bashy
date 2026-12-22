---
id: 351235777dd6
kind: feature
title: Start and stop a session on the other outpost as typed calls (brief, wrap-up, exit)
seq: 5048
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:57.676545Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

Start and stop a session on the other outpost as typed calls: start with a brief, wrap-up, exit; with the owner's approval where the gate asks for one. Today sessions are started by the owner by hand.
Relates 9e8109a9a1ff (sphere run/steer with no SSH) and 573b806935a9 (a command follows its owner to their other outposts).

Acceptance (added after the supervisor read the filing):
- The brief states the authority the managers had to guess: who owns the shared installed binary, the shared hosts and the cloud budget, and what counts as a retry (whether a rerun after a recorded root cause counts toward the three-failure pause; relates 76945659).
- Every vendor receives the same brief record with a task ID, revision, goal, allowed changes, stop conditions, evidence, decision owner and reply route.
