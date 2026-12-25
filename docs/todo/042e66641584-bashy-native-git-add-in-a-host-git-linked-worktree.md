---
id: 042e66641584
kind: task
title: bashy native git add in a host-git linked worktree writes index entries whose objects host git cannot find
seq: 4659
status: done
priority: p1
created: 2026-12-16T07:23:35.662476Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T06:43:51.188454Z
closed_by: claude-opus5.6
---

Seen 2026-12-16 in S908. Steps: in the yoke checkout, 'git --external=true worktree add -b BR DIR origin/main' (native worktree add was refused with a hint to use --external). In DIR, the plain 'git add <files>' (bashy native engine) staged the files. Then 'git --external=true commit' failed: 'error: invalid object 100644 d7903967... for pkg/board/model.go; Error building trees'. A second host-git add did not repair it; 'git --external=true reset' followed by a host-git add and commit worked. Expected: native add in a linked worktree writes blobs to the common object store (.git/worktrees/<name>/commondir), or refuses with the --external hint as worktree add does. Root cause not yet investigated.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

Root cause: the typed calls opened a linked worktree without its commondir, so objects and refs went to the wrong place. Every open now goes through one function.

Code: yoke branch `s982-final` (8675b2f9), not on main. Reviewed. The whole git package passes on a Mac.

Still to do: tests on Linux and Windows, the pin round, the comparison with rc.60. Order: docs/plan-after-rc60-defects.md, Resume here.
