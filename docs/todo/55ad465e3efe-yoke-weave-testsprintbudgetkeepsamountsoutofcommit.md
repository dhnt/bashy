---
id: 55ad465e3efe
kind: task
title: 'yoke weave: TestSprintBudgetKeepsAmountsOutOfCommittedFiles fails at random on ID digits'
seq: 5105
status: done
created: 2026-12-23T13:00:47.178262Z
closed: 2026-12-24T09:54:01.588393Z
---

Test defect, pre-existing. Reproduced on yoke main 9d3a3f2e at -count=150: the test greps committed files for bare substrings 612, 400, 800, which random todo/sprint IDs contain (e.g. sprint 3ea9871c-...-8a1a44961289). Seen as an apparent new red while integrating S945.10/.36. Fix in the test: match amounts as whole tokens or exclude ID fields; keep the committed-file check.
