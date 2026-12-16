---
id: e8cacc28a0f1
kind: task
title: Bring the Windows host's bashy to the current build
seq: 4578
status: done
priority: p1
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T22:06:30.632628Z
assignee: pool-5fpm4wdenammxhgf
sprint: 897
sprint_id: 0c4fc4e3-402f-5783-a91f-26c3eb789de9
sprint_title: Linux and Windows outposts serve sprint workers
closed: 2026-12-16T02:10:19.323696Z
closed_by: claude-fable5.2
---

Found 2026-12-15: the bashy on the owner's Windows host is older than the dev box build: no codex-gpt6.3-astra binding, 'bashy codex' and 'bashy update' report command not found, and its managed codex is an older pin. Bring it to the current reviewed build by the usual route for test hosts (built from the pushed source), then rerun 'bashy agent verify --live' for codex and record the result. codex and gh are already signed in there; do not sign out or touch credentials.
