---
id: fccb97c792ce
kind: bug
title: 'sprint: a story store reached through a symlink and its real path counts as two stores; weave start refuses the claim (''resolves to 2 stores'') and untrack cannot remove the real-path root'
seq: 4370
status: done
priority: p1
labels:
    - sprint
created: 2026-12-14T06:24:49.331584Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T11:16:44.45186Z
closed_by: claude-opus5.5-s863
---

Found 2026-12-13 conducting Sprint 851 on the dev box. The umbrella checkout is reachable as a symlinked working directory and by its real path. 'bashy sprint goal link 851 G1 --story ID --repo "$PWD"' (real path) added the real path to the sprint's story_roots. After that, 'weave start' for any story in the store failed: 'explicit story ... resolves to 2 stores; require an unambiguous sprint/story link'. 'bashy sprint untrack 851' run from the real path reported the symlink path instead ('does not track <symlink path>'), so the real-path root could not be removed by command; it was cleared by editing ~/.bashy/sprint/queue.json (backup kept). Expected: store identity by canonical real path (filepath.EvalSymlinks) everywhere: track, untrack, goal link and story resolution. Fix with a test that uses a symlinked root.
