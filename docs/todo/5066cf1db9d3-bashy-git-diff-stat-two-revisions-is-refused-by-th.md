---
id: 5066cf1db9d3
kind: bug
title: 'bashy git diff --stat (two revisions) is refused by the native git engine: legit flag, exit 1'
seq: 4354
status: done
priority: p0
labels:
    - git
created: 2026-12-14T01:52:44.208969Z
assignee: codex-gpt6.2-astra
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-14T04:31:59.952515Z
closed_by: claude-opus5.5-s849
---

Found 12-13 by the S849 G4 lane reviewing a local PR. `bashy git diff A B` works; `bashy git diff --stat A B` and `bashy git diff A B --stat` exit 1 with "not served by the native git engine; retry with --external=true ... not supported by the pure-Go implementation". --stat is documented upstream git diff (git-diff(1), diff-options). Expected: the per-file summary and the "N files changed, X insertions(+), Y deletions(-)" line, as host git prints. Fix in the native engine with a test per form (--stat before and after the revisions, one rev, two revs, A..B), compared against the real tool output. The engine fell back to a host git only because the dev box has one; on a host without git (image, gate host driver PATH) the agent is stuck.
