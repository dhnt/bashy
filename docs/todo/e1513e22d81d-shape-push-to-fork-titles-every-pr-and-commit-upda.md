---
id: e1513e22d81d
kind: bug
title: shape push --to fork titles every PR and commit "Update <name>", dropping the reviewed local PR title and provenance
seq: 4355
status: todo
priority: p2
labels:
    - shape
created: 2026-12-14T01:55:52.222272Z
---

Found 12-13 by S849 G4 (PR qiangli/bashy#26). yoke pkg/shape/fork.go buildForkPR commits and opens the fork PR with title "Update <name>" and a body of only Signed-off-by, so the upstream PR loses the reviewed local PR title, the Shape-Request, Shape-Agent and the linked todo/story. PR 24 got a real title only by a manual edit. Expected: commit headline and PR title from the reviewed local PR (pr.Title, trimmed to one line), body carrying the shape request and provenance, plus Signed-off-by. Test: a fork push of a local PR with a title produces that title on commit and PR.
