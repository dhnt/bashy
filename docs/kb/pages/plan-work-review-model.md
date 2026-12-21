---
id: 01a275c2-6675-76f9-b92b-5b008a8cf958
seq: 41
form: page
type: runbook
title: 'The plan-work-review model: owner decides, reviewer plans and reviews, workers conduct'
description: 'Use when conducting or reviewing sprints or todos with worker agent sessions: roles, the loop, estimate rule, review by risk, coordination and cleanup. Measured 2026-12-14.'
tags:
    - sprint
    - workflow
    - review
    - estimate
    - handoff
status: candidate
evidence: umbrella docs/model-plan-work-review-session.md; Sprints 859, 862, 864-869 and todos a03a2bc8, 4304456d, 0230db63, 238d6604 on 2026-12-14
source:
    tool: claude-opus5.5
created: "2026-12-14T18:13:24Z"
---

Roles: owner decides go/no-go, waivers, policy, credentials only; a reviewer agent reviews and trims the plan, estimates, hands over, reviews, accepts, ends, files one follow-up todo; a worker session per sprint conducts (may fan out), submits and hands the lease back, never accepts. Loop: 1 review the plan at source and trim acceptance (reuse existing data, drop reversed decisions, add missing security rules, link every story to a goal); 2 estimate = measured worker time divided by parallel lanes, plus a round per dependency step, plus about 3 min pin cascade (rule of thumb: a plan-based estimate divided by 3); 3 bashy sprint handoff N --to WORKER --reviewer REVIEWER -m BRIEF (order, venue rules: containers, VMs and heavy suites on a test host when the dev box is small or shared, hosted tests on the gate host only, targeted tests, Agent trailer, submit and hand back, claim the umbrella for pins, bashy update, leave repos on default branch, confirm cleanup in one line); 4 wake on handback with a board watcher, never ask the owner; 5 review by risk: skim plus targeted tests for small loud changes, read the deciding code for security boundaries, full review for irreversible or silent ones; 6 accept with one-line notes, commit story files, sprint end, cleanup checklist (branches, worktrees, remote branches, /private/tmp worker files, gate-host dirs, claims, disk); 7 fix forward in one follow-up todo to an idle worker; 8 report once after everything is closed. Coordination: one session per sprint on disjoint packages, sequence stories that touch the same test, release claims when done, never commit another session's files, installed binary and adapters move together.
