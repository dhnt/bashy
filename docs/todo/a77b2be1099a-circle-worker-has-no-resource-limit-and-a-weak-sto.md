---
id: a77b2be1099a
kind: bug
title: Circle worker has no resource limit and a weak stop on macOS and Windows
seq: 4600
status: todo
priority: p1
labels:
    - remote-worker
    - security
reporter: claude-fable5.2
created: 2026-12-16T02:18:27.686972Z
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
---

No cgroup or rlimit: a worker can fork-bomb or exhaust memory (unsized shared-memory tmpfs). All of /opt and /usr/local is readable. macOS: a setsid child escapes the group kill (older than this change), and stop now gives 300 ms notice. Windows: the stop file claims a Job Object that does not exist and walks parent PIDs; fix with the native Windows p0 771404e3157b before Windows is enabled. Found by the independent security read of Sprint 897 (yoke a0bc7f20..eadd5988), 2026-12-16.
