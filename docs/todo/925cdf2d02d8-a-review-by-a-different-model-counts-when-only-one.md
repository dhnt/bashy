---
id: 925cdf2d02d8
kind: enhancement
title: A review by a different model counts when only one vendor is available or has quota
seq: 1798146138
status: todo
priority: p1
labels:
    - workflow
created: 2026-12-27T08:37:50.212308Z
---

Owner, 2026-12-27: 'a different model should do if only one vendor is available on the outpost' and 'or only one vendor has quota (not to block the sprint)'. Today requireSprintReviewer (yoke pkg/weave/sprint_review_loop.go) always demands another vendor. Change: another vendor first; when none is installed, signed in and within quota, a different model of the same vendor counts, and the card says so. Same rule in the reviewer choice of 'sprint review'. Also seen: an author name from a session (codex-174a20cf) cannot be resolved, so a real review by another vendor is not counted; and 'sprint review' refuses with a stale-probe message instead of probing. Contract first: shapeware/chain-of-command.
