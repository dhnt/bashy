---
id: 042e66641584
kind: task
title: bashy native git add in a host-git linked worktree writes index entries whose objects host git cannot find
seq: 4659
status: doing
priority: p1
created: 2026-12-16T07:23:35.662476Z
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
---

Seen 2026-12-16 in S908. Steps: in the yoke checkout, 'git --external=true worktree add -b BR DIR origin/main' (native worktree add was refused with a hint to use --external). In DIR, the plain 'git add <files>' (bashy native engine) staged the files. Then 'git --external=true commit' failed: 'error: invalid object 100644 d7903967... for pkg/board/model.go; Error building trees'. A second host-git add did not repair it; 'git --external=true reset' followed by a host-git add and commit worked. Expected: native add in a linked worktree writes blobs to the common object store (.git/worktrees/<name>/commondir), or refuses with the --external hint as worktree add does. Root cause not yet investigated.
