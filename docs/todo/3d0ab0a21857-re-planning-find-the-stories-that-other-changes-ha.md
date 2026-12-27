---
id: 3d0ab0a21857
kind: feature
title: 'Re-planning: find the stories that other changes have touched'
seq: 1798146186
status: todo
priority: p2
labels:
    - agents
created: 2026-12-27T18:59:05.052066Z
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
depends:
    - a4a0af3f3c81
---

Step 6 of 83b91f83240d (owner idea 2026-12-27). Waits for the measurement.
Other agents change the same repositories, so a story may be fixed, outdated or blocked by someone else's change. A command lists, without a model: open stories whose files or modules moved since the plan, commits and closed stories in the same place, and whether the story's own failing test still fails on current heads. Nothing moved: no re-plan.
The supervisor decides per story: keep, change, close as already fixed with the passing test as proof, or a full re-plan by the manager.
Accept: a story fixed by another commit is found and its test proves it; an untouched sprint reports nothing; bashy closes no story by itself.
