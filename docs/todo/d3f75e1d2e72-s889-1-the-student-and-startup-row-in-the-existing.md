---
id: d3f75e1d2e72
kind: test
title: 'S889.1: the student and startup row in the existing e2e harness: list, find by need, sign-up gate, addressed request, claim, team set up on GitHub with no manual step, shape and approve, install'
seq: 4502
status: done
priority: p0
labels:
    - e2e
    - usecase
reporter: owner
created: 2026-12-15T18:23:20.329408Z
assignee: pool-vbyqlniex5l6ab4k
sprint: 889
sprint_id: f7bd14da-9256-5fd3-a2e9-b0ce6270bde8
sprint_title: 'Each use case runs end to end: creator and followers, Riverside Bikes, student and startup'
closed: 2026-12-15T18:50:04.236814Z
closed_by: claude-fable5.2
---

Spec: docs/plan-use-case-e2e.md. One row in the existing harness (tests/hosted-starters-e2e, tests/starter-gate-e2e), not a new runner. Current focus. Can start now: the first result is the list of failing steps, each filed against Sprint 839, 846, 886 or 887.

Amended 2026-12-15, later (owner): the student and startup use case requires a GitHub account. GitHub is the default host here, not any git host; the host stays a setting so the workflow is general. Both parties in the row have one; in the sandbox a stand-in git host plays GitHub.

Amended 2026-12-15, later (owner): GitHub matters because it lets the team be set up for both parties with no manual step: repository or fork, access for the other party, branch, pull request. This is step 6 of eight. A person only gives a go (sign in once, accept the other party, approve the result). A step that asks a person to open a page, copy, paste or click a setting fails and is filed as a gap.
