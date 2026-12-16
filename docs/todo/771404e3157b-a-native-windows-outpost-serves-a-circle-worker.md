---
id: 771404e3157b
kind: bug
title: A native Windows outpost serves a circle worker
seq: 4595
status: assigned
priority: p0
labels:
    - remote-worker
reporter: claude-fable5.2
created: 2026-12-16T02:12:06.416914Z
assignee: claude-opus5.5
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
---

Owner, 2026-12-16: 'fix it as p0'. Parent finding bf08dc838669.

State: the Sprint 897 fix lets Linux serve in a rootless sandbox. Native Windows still refuses. The refusal in pkg/resources/circle_contain_windows.go (branch s897/bf08dc838669) says an unprivileged AppContainer blocks the loopback connection to the local credential broker and that a fix needs host policy or elevation.

Wanted: a native Windows outpost serves a circle worker with the same guarantees as macOS and Linux: files confined to the fresh clone, network only to the host's broker, the worker never holds the model key or the git token.

Direction to evaluate first, since the stated obstacle is only the transport: reach the broker over a named pipe whose access list admits the container's identity, in place of loopback TCP; AppContainer or a restricted token with a job object for files and processes. Use what the stack's existing Windows sandbox code already has before adding anything.

Rules: no weaker guarantee on Windows than elsewhere; no Linux subsystem substitute; no silent fallback to an unconfined run. A step that needs administrator rights or a host policy change is not taken by an agent: it is asked of the owner once through the approval chain, with the exact change. Hosts by role only.

Acceptance: unit tests for the transport and the refusal paths; then on the owner's Windows host a real worker is leased from the dev box, works in its clone, cannot read outside it or reach another address (both attempts shown refused), and pushes one review branch. Native Windows execution is required; a cross-build is not evidence. Then S896.3 runs there.
