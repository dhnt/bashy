---
id: d96ecb8ee795
kind: bug
title: Sprint show creates backlog cards for historical sprints, including explicit done records
seq: 5024
status: todo
priority: p1
labels:
    - sprint
created: 2026-12-22T01:35:39.383129Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

Product defect in yoke pkg/weave/sprint_from_repo.go. On rc.59 fbace1c4 with yoke e0291806, ten host backlog cards were created from stories alone (777, 782, 813, 841, 849, 866, 886, 913, 926, 944). All attached stories are terminal. The open-only handoff 2672a895 omitted historical records by design. Example 782 (757454c9-e7d2-5d7c-8e41-6b6ad38a03a9) was closed at 666dd8b4. With an empty isolated sprint store, board alone omits it. Show 782 creates a persistent backlog card. Show 947 (e6a39621-5526-532e-9003-7bb2092f9921) also creates backlog despite the committed done record. cardFromRepoLocked only honors doing. Existing cards win on subsequent board calls. Direct submodule discovery adds only 651 in this checkout. Regress board then show by UUID and number then board again on fresh stores. Honor explicit done, keep recordless historical lookups with only terminal stories out of open columns without inferring lifecycle completion, preserve open records and existing active cards. Leave existing local cards unchanged. Any cleanup is separate and explicitly authorized. Related f0cac0deb4d3.
